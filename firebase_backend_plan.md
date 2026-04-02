# Firebase Backend Plan for Turf Booking App

## Scope

This document is for Phase 6A backend planning only.

It is based on the current Flutter app flow and local runtime in:

- `lib/app/routes/app_router.dart`
- `lib/core/session/local_session_store.dart`
- `lib/features/my_bookings/presentation/state/local_booking_store.dart`
- `lib/features/favorites/presentation/state/local_favorites_store.dart`
- `lib/features/owner_operations/presentation/state/local_owner_operations_store.dart`
- `lib/features/owner_bookings/presentation/state/local_owner_bookings_bridge.dart`
- `lib/features/earnings/presentation/state/local_earnings_runtime_bridge.dart`

No Firebase code is added in this phase.

## Current app observations that drive the backend plan

### Screen and role flow

- Auth is currently local-only and creates a runtime session from login/signup.
- Routing is gated by `isSignedIn` and `activeRole`.
- The app supports two role experiences: `user` and `owner`.
- The current role switch is a frontend session toggle, not a backend permission change.

### User flow in the current runtime

- User can browse turfs, open turf details, select date/slot, confirm a booking, view bookings, manage favorites, and open profile.
- Turf listing and turf details are mock-data driven.
- Slot selection is generated locally from turf pricing and slot templates.
- Booking confirmation writes into `local_booking_store`.
- Favorites are stored in `local_favorites_store`.

### Owner flow in the current runtime

- Owner dashboard, my turf, manage slots, owner bookings, earnings, and owner profile all depend on local owner runtime state.
- Owner turf and slot control come from `local_owner_operations_store`.
- Owner bookings are built by combining seeded owner-booking mock data with user-created bookings.
- Earnings are derived from owner-visible bookings plus seeded earnings data.

### Important runtime gaps to solve in backend design

- User-side turf IDs and owner-side managed turf IDs are not one canonical ID set today.
- Owner booking visibility currently falls back to turf-name matching when IDs do not line up.
- User slot selection and owner slot management come from different local sources today.
- Booking dates and times are mostly stored as display labels, not canonical query-friendly fields.

The backend plan below fixes those gaps by making `turfId`, `slot date`, and `slot key` the single source of truth across both roles.

---

## 1. App backend overview

### Required for V1

- Firebase Authentication
  - Email/password auth matches the current login/signup UI.
- Cloud Firestore
  - Primary source of truth for users, turfs, slots, bookings, and favorites.
- Firebase Storage
  - Turf images and user profile images.

### Optional or later

- Cloud Functions
  - Recommended later for hardened booking creation, payout workflows, and notifications.
  - Not required for the first backend-connected version if booking is handled with carefully designed Firestore transactions.
- Firebase Cloud Messaging
  - Later for booking reminders, owner alerts, and cancellation updates.
- Custom claims
  - Optional later if owner-role enforcement should move from Firestore role docs to auth claims.

### V1 recommendation

Build V1 on:

- Firebase Auth
- Firestore
- Storage

Keep Cloud Functions and FCM as later hardening layers, not first-step blockers.

---

## 2. Role model

### Recommended approach

Use one Firebase Auth account per person and one Firestore user document per auth UID.

Recommended user document shape:

`users/{uid}`

- `roles.user: true|false`
- `roles.owner: true|false`
- `lastActiveRole: "user" | "owner"`
- `ownerStatus: "not_requested" | "pending" | "approved" | "suspended"`

### Why one user document should support both roles

This matches the current frontend behavior:

- one login
- one session
- role switching inside the app

It avoids duplicate accounts for the same email and keeps:

- favorites
- profile
- bookings
- owner data

anchored to one identity.

### How role should be stored

Store role entitlement in Firestore on the user document, not only in frontend state.

Recommended fields:

- `roles.user`
- `roles.owner`
- `lastActiveRole`
- `ownerStatus`

Notes:

- `roles.user` will usually be `true` for all normal accounts.
- `roles.owner` should only become `true` after owner onboarding or approval exists.
- `ownerStatus` gives a safe way to prevent owner access before approval.

### How safe role switching should work

- Frontend may keep a local `activeRole` for routing, just like `local_session_store` does now.
- Backend permissions must never trust the frontend role toggle alone.
- Every owner write must still be checked against Firestore role data and turf ownership.
- When the user switches roles in the UI, update `lastActiveRole` for convenience only.

### How frontend local role flow maps to backend reality

Current:

- `sessionStore.activeRole` decides the route tree.

Future:

- Firebase Auth decides whether the user is signed in.
- `users/{uid}` decides which roles the user is actually allowed to use.
- frontend `activeRole` becomes a UX selection, not a source of truth for authorization.

### Recommendation for role selection screen behavior later

- If both `roles.user` and `roles.owner` are true, keep the current role selection flow.
- If only one role is enabled, auto-route to that role home.
- If owner approval is pending, hide or disable owner mode.

---

## 3. Firestore schema proposal

## 3.1 `users`

### Path

`users/{uid}`

### Purpose

Primary identity, profile, and role document for the signed-in person.

### Document ID strategy

- Use Firebase Auth UID as document ID.

### Important fields

- `uid`
- `displayName`
- `email`
- `phone`
- `photoUrl`
- `city`
- `roles: { user: bool, owner: bool }`
- `lastActiveRole`
- `ownerStatus`
- `ownerBusinessName`
- `createdAt`
- `updatedAt`

### Relationships

- one user can create many bookings
- one owner can own many turfs
- one user can have many favorites

### Screens/features depending on it

- login/signup session restore
- role selection
- profile
- owner profile
- role switch persistence

---

## 3.2 `turfs`

### Path

`turfs/{turfId}`

### Purpose

Canonical venue document shared by both user and owner flows.

This must replace the current split between user-side turf IDs and owner-side managed turf IDs.

### Document ID strategy

Recommended:

- Firestore auto ID, or a stable generated ID like `turf_<shortid>`

Avoid using display name as identity.

### Important fields

- `ownerId`
- `name`
- `description`
- `category`
- `status: "active" | "maintenance" | "inactive"`
- `isPublished`
- `locationText`
- `city`
- `area`
- `geo: { lat, lng }`
- `distanceSortAnchor` later if needed
- `phoneNumber`
- `basePricePerHour`
- `peakPricePerHour`
- `openHoursText`
- `amenities: string[]`
- `highlights: string[]`
- `coverImage`
- `galleryImages: []`
- `ratingAverage`
- `ratingCount`
- `createdAt`
- `updatedAt`

### Relationships

- belongs to one owner user
- has many slot-day documents
- has many bookings
- can be favorited by many users

### Screens/features depending on it

- user home recommendations
- turf listing
- turf details
- slot selection context
- owner dashboard
- my turf
- owner bookings
- earnings breakdown

---

## 3.3 `turfs/{turfId}/slot_days`

### Path

`turfs/{turfId}/slot_days/{dateKey}`

### Purpose

Single source of truth for per-turf, per-date slot availability.

### Document ID strategy

- `dateKey` in `YYYY-MM-DD`
- Example: `2026-04-03`

### Important fields

- `turfId`
- `ownerId`
- `dateKey`
- `timezone`
- `slots`
- `counts`
- `createdAt`
- `updatedAt`

Recommended `slots` map shape:

```text
slots: {
  "06:00-07:00": {
    slotKey: "06:00-07:00",
    startTime: "06:00",
    endTime: "07:00",
    status: "available" | "peak" | "blocked" | "booked",
    price: 1200,
    note: "Morning pick",
    bookingId: null,
    updatedAt: <timestamp>,
    updatedBy: <uid>
  }
}
```

Recommended `counts` summary:

- `available`
- `peak`
- `blocked`
- `booked`
- `total`

### Relationships

- child of one turf
- each slot may point to one booking via `bookingId`

### Screens/features depending on it

- turf details availability preview
- slot selection
- manage slots
- owner dashboard availability snapshot
- my turf operational summaries

### Why this model is recommended for V1

- one read can load the whole selected day for a turf
- owner slot-management screen already works like a per-day editor
- user slot-selection screen also works like a per-day view
- it keeps booking concurrency scoped to one day document instead of many documents

---

## 3.4 `bookings`

### Path

`bookings/{bookingId}`

### Purpose

Canonical reservation record for both user and owner workflows.

### Document ID strategy

- Firestore auto ID for write simplicity
- also store a readable `bookingRef`

Example:

- document ID: auto generated
- `bookingRef: "BK-20260403-8F2D"`

### Important fields

- `bookingRef`
- `userId`
- `ownerId`
- `turfId`
- `slotDateKey`
- `slotKey`
- `slotStartAt`
- `slotEndAt`
- `timezone`
- `bookingStatus: "confirmed" | "completed" | "cancelled"`
- `paymentStatus: "pending" | "paid" | "refunded"`
- `priceBreakdown: { subtotal, convenienceFee, platformFee, taxes, total }`
- `totalAmount`
- `turfSnapshot: { name, locationText, category, coverImage }`
- `createdAt`
- `updatedAt`
- `cancelledAt`
- `cancelledBy`
- `completionMarkedAt`

### Relationships

- belongs to one user
- belongs to one owner
- belongs to one turf
- corresponds to one slot on one slot-day document

### Screens/features depending on it

- booking confirmation
- my bookings
- booking details
- owner bookings
- earnings

### Important note

The current `BookingItem` stores display labels like `bookingDateLabel` and `slotLabel`.

Backend should store canonical values first:

- `slotDateKey`
- `slotStartAt`
- `slotEndAt`

The UI can continue deriving display labels from those canonical fields.

---

## 3.5 `users/{uid}/favorites`

### Path

`users/{uid}/favorites/{turfId}`

### Purpose

Private saved-turf list for each user.

### Document ID strategy

- use `turfId` as document ID

This makes toggle favorite simple:

- create doc to favorite
- delete doc to unfavorite

### Important fields

- `turfId`
- `createdAt`
- `turfSnapshotLite`

Recommended `turfSnapshotLite` fields:

- `name`
- `locationText`
- `category`
- `pricePerHour`
- `ratingAverage`
- `coverImage`
- `isCurrentlyBookable` optional

### Relationships

- child of one user
- points to one turf

### Screens/features depending on it

- favorites page
- turf details favorite state
- profile stats later

---

## 3.6 Earnings and payout data

### V1 recommendation

Do not create a separate `earnings` collection yet.

For V1, derive earnings from bookings using:

- `ownerId`
- booking date range
- booking status
- payment status

### Optional later collections

- `payouts/{payoutId}`
- `owner_finance_summaries/{ownerId}`

These are useful later, but not required for first backend integration.

### Screens/features depending on it

- earnings page
- owner dashboard revenue widgets later

---

## 4. Booking architecture

### Current flow to preserve

Current user flow is:

1. user opens turf details
2. user opens slot selection
3. user selects date and slot
4. user opens booking confirmation
5. user confirms booking
6. booking appears in My Bookings
7. owner-visible bookings and earnings should reflect the same booking

### Recommended V1 booking flow

1. Load turf document by `turfId`
2. Load `slot_days/{dateKey}` for selected date
3. User selects one slot with status `available` or `peak`
4. On confirmation, run a Firestore transaction that:
   - re-reads the slot-day document
   - verifies the slot is still bookable
   - creates a booking document
   - updates the slot status to `booked`
   - stores the new `bookingId` on the slot
5. User bookings screen reads from `bookings where userId == current uid`
6. Owner bookings screen reads from `bookings where ownerId == current uid`

### How turf selection maps to booking creation

The selected turf must contribute:

- `turfId`
- `ownerId`
- `name`, `location`, `category`, `coverImage` snapshot
- slot pricing context

This removes the current runtime problem where owner and user records do not always share the same turf identity.

### How date and slot should be stored

Store both canonical and display-friendly information.

Canonical:

- `slotDateKey`
- `slotKey`
- `slotStartAt`
- `slotEndAt`
- `timezone`

Snapshot/display:

- `turfSnapshot`
- `priceBreakdown`
- `bookingRef`

### Recommended booking statuses for V1

Use a simple lifecycle:

- `confirmed`
- `completed`
- `cancelled`

Map to current UI:

- user `upcoming` = backend `confirmed` and start time is in the future
- user `completed` = backend `completed`
- user `cancelled` = backend `cancelled`
- owner `ongoing` = derived in UI when current time is between `slotStartAt` and `slotEndAt` and booking is still `confirmed`

This avoids overloading one field with both lifecycle and time-window meaning.

### How owner-visible bookings should be queried

Read from:

- `bookings where ownerId == currentOwnerUid`

Then filter or group in UI by:

- date
- turf
- status

This fully replaces the current `LocalOwnerBookingsBridge` name-matching workaround.

### Cancellation and completion later

V1:

- user can view bookings
- owner can read bookings

Later:

- owner marks `confirmed -> completed`
- user or owner can mark `confirmed -> cancelled` according to policy
- cancellation reason and refund state can be added

### Double-booking prevention

Conceptual V1 solution:

- booking creation must be transactional against the target slot-day document
- slot status change and booking write happen in the same transaction
- only slots in `available` or `peak` status may transition to `booked`

Important:

- this is the highest-risk write path in the app
- if rules become too complex, move booking creation into Cloud Functions later

---

## 5. Slot architecture

### Recommended V1 model

Store slots under each turf and date:

`turfs/{turfId}/slot_days/{dateKey}`

Each day document contains all slot rows for that day.

### Supported slot states

- `available`
- `peak`
- `blocked`
- `booked`

### Meaning of each state

- `available`: user can book it at standard pricing
- `peak`: user can book it at peak pricing
- `blocked`: owner hold, maintenance, or unavailable window
- `booked`: locked by an existing booking

### How slot availability should be updated

Owner actions:

- can change `available <-> blocked`
- can change `available <-> peak`
- should not freely edit already `booked` slots

Booking actions:

- `available/peak -> booked`

Cancellation later:

- `booked -> available` or `booked -> peak`
- choice depends on whether the original slot was standard or peak

### Cleanest Firebase-friendly option for this app

Recommended:

- per turf
- per date
- all slots in one day document

Why it fits this app:

- current manage-slots UI already edits a whole day view
- current slot-selection UI already reads a whole day view
- a day-level document gives low-latency reads for the exact user interaction pattern

### Tradeoffs

Pros:

- one document read per selected day
- simple owner day editing
- easy summary counts for dashboard

Cons:

- slot-level rule validation inside a map is more complex than document-per-slot
- very large slot grids could eventually outgrow a day-doc pattern

V1 conclusion:

- use day documents now
- only move to document-per-slot later if scale actually demands it

---

## 6. Favorites architecture

### Option A: array on `users/{uid}`

Pros:

- simple for very tiny lists

Cons:

- poor for toggle metadata
- poor for ordering
- poor for scaling
- entire user doc changes for every favorite toggle
- harder to secure and query cleanly

### Option B: separate favorites subcollection

Path:

`users/{uid}/favorites/{turfId}`

Pros:

- easy toggle by doc create/delete
- private by path
- supports created time and snapshots
- easier future pagination

Cons:

- slightly more reads than an array

### V1 recommendation

Use the subcollection model.

This maps cleanly to the current `local_favorites_store` behavior and avoids user-doc bloat.

---

## 7. Storage architecture

### Recommended Storage usage

Use Firebase Storage for:

- turf cover images
- turf gallery images
- user profile images
- owner business/profile images later

### Suggested folder structure

- `users/{uid}/profile/avatar.jpg`
- `users/{uid}/profile/{fileName}`
- `turfs/{turfId}/cover/{fileName}`
- `turfs/{turfId}/gallery/{fileName}`

### Ownership considerations

- a signed-in user can upload only their own profile image
- an approved owner can upload only for turfs they own
- one owner should not upload into another owner's turf folder

### Metadata linkage with Firestore

Store Storage references in Firestore, not only raw download URLs.

Recommended turf image object fields:

- `path`
- `downloadUrl`
- `alt`
- `sortOrder`
- `uploadedAt`

Recommended profile image fields:

- `photoPath`
- `photoUrl`
- `updatedAt`

### V1 simplification

Keep image metadata inside:

- `users/{uid}`
- `turfs/{turfId}`

Do not create a separate media collection unless gallery complexity grows.

---

## 8. Security rules planning

This section is strategy only, not final production rules.

### Users

Rule strategy:

- authenticated users can read their own user doc
- authenticated users can update only their own editable profile fields
- users must not be able to change:
  - `roles`
  - `ownerStatus`
  - protected finance/admin fields

### Turfs

Rule strategy:

- public or authenticated users can read only published turf docs needed for browse/details
- owners can read/write only turfs where `ownerId == request.auth.uid`
- owner writes should also require `users/{uid}.roles.owner == true`

### Slot-day documents

Rule strategy:

- users can read slot availability for bookable turfs
- owners can update slot-day docs only for turfs they own
- owners should not be able to arbitrarily rewrite booking-linked slots without policy

Important note:

The user booking write path is the hardest rule surface in this app. If booking remains client-transaction based in V1, rules will need careful validation of the slot transition. If that becomes brittle, move booking creation to a callable function later.

### Bookings

Rule strategy:

- user can read only bookings where `userId == request.auth.uid`
- owner can read only bookings where `ownerId == request.auth.uid`
- user can create bookings only for themselves
- owner should not be able to create arbitrary customer bookings from the client in V1
- user should not be able to change owner-facing or finance fields after creation
- owner may later update only allowed lifecycle fields for their own turf bookings, such as `completed`

### Favorites

Rule strategy:

- only the owning user can read/write `users/{uid}/favorites/*`

### Rule hardening priorities

Highest priority:

- prevent wrong-role owner writes
- prevent booking writes for another user
- prevent booking reads across users
- prevent cross-owner turf and slot writes
- prevent private favorites leakage

---

## 9. Query and index planning

## 9.1 Important query patterns

### Browse active turfs

Query pattern:

- `turfs where isPublished == true and status == "active"`

Optional filters:

- `category`
- `city`
- `area`

Used by:

- user home
- turf listing

### Filter by category or location

Query pattern:

- `turfs where isPublished == true and status == "active" and category == ...`
- optionally filter city/area

Used by:

- turf listing
- future real search/filter

### Get turf detail

Query pattern:

- direct document read by `turfId`

Used by:

- turf details
- slot selection context

### Get slots for turf/date

Query pattern:

- direct document read:
  - `turfs/{turfId}/slot_days/{dateKey}`

Used by:

- slot selection
- manage slots
- dashboard summaries later

### Get bookings for a user

Query pattern:

- `bookings where userId == uid orderBy slotStartAt desc`

Optional future filter:

- `bookingStatus`

Used by:

- my bookings
- booking details
- profile stats

### Get bookings for an owner's turfs

Query pattern:

- `bookings where ownerId == uid orderBy slotStartAt desc`

Optional filters:

- `bookingStatus`
- `turfId`
- date range

Used by:

- owner bookings
- owner dashboard widgets

### Get favorites for a user

Query pattern:

- `users/{uid}/favorites orderBy createdAt desc`

Used by:

- favorites page
- favorite state bootstrap

### Get owner turfs

Query pattern:

- `turfs where ownerId == uid orderBy updatedAt desc`

Used by:

- my turf
- manage slots
- owner dashboard

### Earnings-related booking queries

Query patterns:

- `bookings where ownerId == uid and bookingStatus in (...) and slotStartAt within range`
- `bookings where ownerId == uid and paymentStatus == "pending"`

Used by:

- earnings
- payout summary later

## 9.2 Likely Firestore indexes

### Turfs

- `(isPublished, status, category)`
- `(isPublished, status, city)`
- `(ownerId, updatedAt desc)`

### Bookings

- `(userId, slotStartAt desc)`
- `(userId, bookingStatus, slotStartAt desc)`
- `(ownerId, slotStartAt desc)`
- `(ownerId, bookingStatus, slotStartAt desc)`
- `(ownerId, turfId, slotStartAt desc)`
- `(ownerId, paymentStatus, slotStartAt desc)` later

### Favorites

- usually no composite index needed for V1 if filtering stays client-side after loading the user's favorites

---

## 10. Migration plan from current local runtime

## 10.1 `local_session_store` -> Firebase Auth + `users/{uid}`

Current responsibility:

- signed-in state
- display name
- email
- active role

Future mapping:

- `isSignedIn` -> Firebase Auth session
- `displayName/email` -> Auth user + `users/{uid}`
- `activeRole` -> frontend role selection backed by `users/{uid}.lastActiveRole`

What can stay:

- a local session facade can remain for routing convenience

What should be replaced:

- mock sign-in session creation

## 10.2 `local_booking_store` -> `bookings`

Current responsibility:

- seeded booking list
- create booking locally
- status grouping

Future mapping:

- read from `bookings where userId == uid`
- create booking via Firestore transaction
- keep a UI mapper that converts Firestore booking docs into `BookingItem`-style view models

What can stay:

- status tabs and booking UI models

What should be replaced:

- in-memory seeded booking list
- locally generated booking IDs as the source of truth

## 10.3 `local_favorites_store` -> `users/{uid}/favorites`

Current responsibility:

- save/remove/toggle favorites
- list favorites

Future mapping:

- favorite toggle becomes subcollection create/delete
- favorite list becomes query on `users/{uid}/favorites`

What can stay:

- current favorites page interaction model
- optimistic UI toggle behavior

What should be replaced:

- seeded favorite list as source of truth

## 10.4 `local_owner_operations_store` -> `turfs` + `slot_days`

Current responsibility:

- managed turf inventory
- per-day slot states
- dashboard counts

Future mapping:

- managed turf list -> `turfs where ownerId == uid`
- slot control -> `turfs/{turfId}/slot_days/{dateKey}`
- summary cards -> derived from live slot-day docs and bookings

What can stay:

- current owner dashboard and manage-slots UI concepts
- local store shape as a presentation adapter if desired

What should be replaced:

- seeded managed turf list
- seeded slot maps

## 10.5 `local_owner_bookings_bridge` -> owner booking queries

Current responsibility:

- builds owner-visible bookings by mixing shared runtime bookings and seeded owner mock bookings
- falls back to turf-name matching

Future mapping:

- query bookings directly by `ownerId`
- derive owner view status from booking timestamps and lifecycle

What can stay:

- a mapper from booking docs to owner booking cards

What should be replaced:

- any name-based turf matching
- any cross-source booking merge logic that exists only because data is split locally

## 10.6 `local_earnings_runtime_bridge` -> derived booking revenue queries

Current responsibility:

- merges seeded earnings data with runtime bookings

Future mapping:

- earnings page should derive from live bookings for the selected owner and date range

What can stay:

- a presentation-layer formatter for:
  - totals
  - averages
  - breakdowns
  - transaction rows

What should be replaced:

- seeded finance totals as the main source

## 10.7 Current UI models that need backend-aware adaptation

The following UI models can remain, but should be built from canonical backend data:

- `BookingItem`
- `FavoriteTurfItem`
- `ManagedTurfItem`
- `OwnerBookingItem`

Key change:

- stop relying on label-only dates, name matching, and split turf IDs
- use canonical `uid`, `turfId`, `slotDateKey`, `slotKey`, and timestamps everywhere underneath

---

## 11. Recommended backend implementation order

1. Firebase project setup and package wiring
2. Firebase Auth integration for login/signup/session restore
3. `users/{uid}` profile creation and session-role persistence
4. Turf read backend for browse, listing, and turf details
5. Favorites sync with `users/{uid}/favorites`
6. Booking creation transaction plus user bookings read
7. Owner turf read and management foundation
8. Slot management backend using `slot_days`
9. Owner bookings read based on `ownerId`
10. Earnings derivation from bookings and payment status
11. Storage integration for profile and turf images
12. Notifications and Cloud Functions hardening later

### Why this order is safest

- it replaces identity first
- then read-only turf data
- then low-risk favorites
- then the high-risk booking transaction
- then owner write paths
- then earnings and media

This minimizes the chance of mixing local mock state with partially connected backend writes.

---

## 12. Risk list

### 1. Double booking

The biggest runtime risk.

Mitigation:

- Firestore transaction on slot-day + booking write
- later move to Cloud Functions if needed

### 2. Wrong role access

The current app switches role locally.

Mitigation:

- backend permissions must check actual role entitlement and turf ownership

### 3. Turf identity mismatch

Current user and owner turf IDs are not one canonical system.

Mitigation:

- one shared `turfs/{turfId}` collection used by both roles

### 4. Slot source divergence

Current user slot selection and owner slot management come from separate local data.

Mitigation:

- both must read from the same `slot_days` documents

### 5. Label-based date/time storage

Current booking models rely on strings like `Fri, Apr 4`.

Mitigation:

- store canonical timestamps and date keys in backend
- derive labels in UI only

### 6. Denormalization drift

Favorites and bookings will store turf snapshots for fast UI.

Mitigation:

- keep turf doc as source of truth
- snapshot only fields needed for history or fast list rendering

### 7. Expensive browse queries

Category/location filtering can grow expensive without planned indexes.

Mitigation:

- keep browse fields flat and index-friendly

### 8. Owner earnings inconsistency

If earnings and payouts become separate too early, totals may drift from bookings.

Mitigation:

- derive V1 earnings from bookings first
- add payout collections later only when truly needed

### 9. Security rule complexity on bookings

Slot mutation plus booking creation is harder than simple CRUD.

Mitigation:

- keep write path narrow
- treat booking creation as the first candidate for future Cloud Functions hardening

---

## 13. Minimal V1 vs later features

### V1 backend essentials

- Firebase Auth with email/password
- `users/{uid}` profile and role data
- `turfs` read flow
- `slot_days` read flow
- booking create/read
- owner turf read
- owner slot management
- owner bookings read
- favorites sync
- Storage for basic profile and turf images

### Later enhancements

- owner onboarding workflow
- custom claims for roles
- Cloud Functions for booking creation hardening
- cancellations and refunds
- payout settings and payout ledger
- FCM reminders and alerts
- advanced search and geospatial discovery
- reviews backend
- notifications center
- reporting and downloadable statements

---

## Recommended V1 collection summary

- `users/{uid}`
- `turfs/{turfId}`
- `turfs/{turfId}/slot_days/{dateKey}`
- `bookings/{bookingId}`
- `users/{uid}/favorites/{turfId}`

Optional later:

- `payouts/{payoutId}`
- `owner_finance_summaries/{ownerId}`

---

## Final recommendation

The safest Firebase V1 for this app is:

- one auth account per person
- one user doc that can support both `user` and `owner`
- one canonical `turfs` collection shared by both sides
- one per-turf, per-date slot source of truth
- one bookings collection queried separately for user and owner views
- one private favorites subcollection per user

The most important architectural correction versus the current local runtime is to unify:

- turf identity
- slot identity
- booking identity

across both role flows before any backend implementation starts.
