import 'package:go_router/go_router.dart';

import '../../core/enums/user_role.dart';
import '../../core/session/local_session_store.dart';
import '../../features/auth/presentation/pages/login_page.dart';
import '../../features/auth/presentation/pages/role_selection_page.dart';
import '../../features/auth/presentation/pages/signup_page.dart';
import '../../features/booking_details/presentation/pages/booking_details_page.dart';
import '../../features/earnings/presentation/pages/earnings_page.dart';
import '../../features/favorites/presentation/pages/favorites_page.dart';
import '../../features/manage_slots/presentation/models/manage_slots_models.dart';
import '../../features/manage_slots/presentation/pages/manage_slots_page.dart';
import '../../features/my_bookings/presentation/pages/my_bookings_page.dart';
import '../../features/my_bookings/presentation/models/booking_item.dart';
import '../../features/my_turf/presentation/pages/my_turf_page.dart';
import '../../features/onboarding/presentation/pages/onboarding_page.dart';
import '../../features/owner_bookings/presentation/pages/owner_bookings_page.dart';
import '../../features/owner_dashboard/presentation/pages/owner_dashboard_page.dart';
import '../../features/owner_profile/presentation/pages/owner_profile_page.dart';
import '../../features/profile/presentation/pages/profile_page.dart';
import '../../features/slot_selection/presentation/models/slot_selection_models.dart';
import '../../features/slot_selection/presentation/pages/booking_confirmation_page.dart';
import '../../features/slot_selection/presentation/pages/slot_selection_page.dart';
import '../../features/splash/presentation/pages/splash_page.dart';
import '../../features/turf_details/presentation/pages/turf_details_page.dart';
import '../../features/turf_listing/presentation/pages/turf_listing_page.dart';
import '../../features/user_home/presentation/pages/user_home_page.dart';
import 'route_names.dart';

final GoRouter appRouter = GoRouter(
  initialLocation: RouteNames.splash,
  refreshListenable: sessionStore,
  redirect: (context, state) {
    final location = state.matchedLocation;
    final isPublicRoute =
        location == RouteNames.splash ||
        location == RouteNames.onboarding ||
        location == RouteNames.login ||
        location == RouteNames.signup;

    if (!sessionStore.isSignedIn) {
      if (location == RouteNames.roleSelection ||
          _isUserRoute(location) ||
          _isOwnerRoute(location)) {
        return RouteNames.login;
      }
      return null;
    }

    if (!sessionStore.hasActiveRole) {
      if (location == RouteNames.roleSelection) {
        return null;
      }

      if (isPublicRoute || _isUserRoute(location) || _isOwnerRoute(location)) {
        return RouteNames.roleSelection;
      }

      return null;
    }

    final activeRole = sessionStore.activeRole!;
    final activeHome = activeRole == UserRole.user
        ? RouteNames.userHome
        : RouteNames.ownerDashboard;

    if (location == RouteNames.login ||
        location == RouteNames.signup ||
        location == RouteNames.onboarding ||
        location == RouteNames.roleSelection) {
      return activeHome;
    }

    if (activeRole == UserRole.user && _isOwnerRoute(location)) {
      return RouteNames.userHome;
    }

    if (activeRole == UserRole.owner && _isUserRoute(location)) {
      return RouteNames.ownerDashboard;
    }

    return null;
  },
  routes: <RouteBase>[
    GoRoute(
      path: RouteNames.splash,
      builder: (context, state) => const SplashPage(),
    ),
    GoRoute(
      path: RouteNames.onboarding,
      builder: (context, state) => const OnboardingPage(),
    ),
    GoRoute(
      path: RouteNames.login,
      builder: (context, state) => const LoginPage(),
    ),
    GoRoute(
      path: RouteNames.signup,
      builder: (context, state) => const SignupPage(),
    ),
    GoRoute(
      path: RouteNames.roleSelection,
      builder: (context, state) => const RoleSelectionPage(),
    ),
    GoRoute(
      path: RouteNames.userHome,
      builder: (context, state) => const UserHomePage(),
    ),
    GoRoute(
      path: RouteNames.turfListing,
      builder: (context, state) => const TurfListingPage(),
    ),
    GoRoute(
      path: RouteNames.turfDetails,
      builder: (context, state) =>
          TurfDetailsPage(turfId: state.pathParameters['id'] ?? ''),
    ),
    GoRoute(
      path: RouteNames.slotSelection,
      builder: (context, state) => SlotSelectionPage(
        args: state.extra is SlotSelectionPageArgs
            ? state.extra as SlotSelectionPageArgs
            : null,
      ),
    ),
    GoRoute(
      path: RouteNames.bookingConfirmation,
      builder: (context, state) => BookingConfirmationPage(
        args: state.extra is BookingConfirmationPageArgs
            ? state.extra as BookingConfirmationPageArgs
            : null,
      ),
    ),
    GoRoute(
      path: RouteNames.myBookings,
      builder: (context, state) => const MyBookingsPage(),
    ),
    GoRoute(
      path: RouteNames.favorites,
      builder: (context, state) => const FavoritesPage(),
    ),
    GoRoute(
      path: RouteNames.profile,
      builder: (context, state) => const ProfilePage(),
    ),
    GoRoute(
      path: RouteNames.bookingDetails,
      builder: (context, state) => BookingDetailsPage(
        booking: state.extra is BookingItem ? state.extra as BookingItem : null,
      ),
    ),
    GoRoute(
      path: RouteNames.ownerDashboard,
      builder: (context, state) => const OwnerDashboardPage(),
    ),
    GoRoute(
      path: RouteNames.myTurf,
      builder: (context, state) => const MyTurfPage(),
    ),
    GoRoute(
      path: RouteNames.manageSlots,
      builder: (context, state) => ManageSlotsPage(
        args: state.extra is ManageSlotsPageArgs
            ? state.extra as ManageSlotsPageArgs
            : null,
      ),
    ),
    GoRoute(
      path: RouteNames.ownerBookings,
      builder: (context, state) => const OwnerBookingsPage(),
    ),
    GoRoute(
      path: RouteNames.earnings,
      builder: (context, state) => const EarningsPage(),
    ),
    GoRoute(
      path: RouteNames.ownerProfile,
      builder: (context, state) => const OwnerProfilePage(),
    ),
  ],
);

bool _isUserRoute(String location) {
  return location == RouteNames.userHome ||
      location == RouteNames.turfListing ||
      location == RouteNames.slotSelection ||
      location == RouteNames.bookingConfirmation ||
      location == RouteNames.myBookings ||
      location == RouteNames.favorites ||
      location == RouteNames.profile ||
      location == RouteNames.bookingDetails ||
      location.startsWith('/turf-details/');
}

bool _isOwnerRoute(String location) {
  return location == RouteNames.ownerDashboard ||
      location == RouteNames.myTurf ||
      location == RouteNames.manageSlots ||
      location == RouteNames.ownerBookings ||
      location == RouteNames.earnings ||
      location == RouteNames.ownerProfile;
}
