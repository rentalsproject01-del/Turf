import 'package:flutter/material.dart';

import '../../../../app/theme/app_colors.dart';
import '../models/owner_profile_models.dart';

const mockOwnerProfile = OwnerProfileData(
  ownerName: 'Rajesh Kumar',
  businessName: 'Green Valley Sports Arena',
  email: 'rajesh.kumar@example.com',
  phone: '+91 98765 43210',
  cityLabel: 'Bangalore, Karnataka',
  businessLabel: 'Venue Owner',
  joinedLabel: 'Joined July 2024',
  avatarLabel: 'RK',
  stats: [
    OwnerProfileQuickStat(label: 'Active turfs', value: '3'),
    OwnerProfileQuickStat(label: 'Today\'s bookings', value: '8'),
    OwnerProfileQuickStat(label: 'Monthly earnings', value: 'Rs 1.24L'),
  ],
);

const ownerOperationsOptions = <OwnerProfileOptionItem>[
  OwnerProfileOptionItem(
    title: 'Edit Business Profile',
    subtitle: 'Update venue info, contact details, and business branding',
    icon: Icons.edit_outlined,
    action: OwnerProfileAction.editBusinessProfile,
    iconTint: AppColors.primary,
  ),
  OwnerProfileOptionItem(
    title: 'My Turf',
    subtitle: 'Review your managed venue inventory and status',
    icon: Icons.storefront_outlined,
    action: OwnerProfileAction.myTurf,
    iconTint: AppColors.primary,
  ),
  OwnerProfileOptionItem(
    title: 'Manage Slots',
    subtitle: 'Slot controls require a selected turf in the current flow',
    icon: Icons.schedule_rounded,
    action: OwnerProfileAction.manageSlots,
    iconTint: Color(0xFF38BDF8),
  ),
  OwnerProfileOptionItem(
    title: 'Owner Bookings',
    subtitle: 'Open the reservation management queue',
    icon: Icons.receipt_long_rounded,
    action: OwnerProfileAction.ownerBookings,
    iconTint: AppColors.accent,
  ),
  OwnerProfileOptionItem(
    title: 'Earnings',
    subtitle: 'Review revenue, settlement, and payout summaries',
    icon: Icons.paid_rounded,
    action: OwnerProfileAction.earnings,
    iconTint: Color(0xFF38BDF8),
  ),
  OwnerProfileOptionItem(
    title: 'Payout Settings',
    subtitle: 'Banking and withdrawal setup will be added later',
    icon: Icons.account_balance_rounded,
    action: OwnerProfileAction.payoutSettings,
    iconTint: AppColors.accent,
  ),
];

const ownerSupportOptions = <OwnerProfileOptionItem>[
  OwnerProfileOptionItem(
    title: 'Notifications',
    subtitle: 'Owner alerts and reminders are still UI-only',
    icon: Icons.notifications_none_rounded,
    action: OwnerProfileAction.notifications,
    iconTint: AppColors.primary,
  ),
  OwnerProfileOptionItem(
    title: 'Help & Support',
    subtitle: 'Get help with owner operations and account setup',
    icon: Icons.help_outline_rounded,
    action: OwnerProfileAction.helpSupport,
    iconTint: Color(0xFF38BDF8),
  ),
  OwnerProfileOptionItem(
    title: 'Terms & Privacy',
    subtitle: 'Business policies and platform rules',
    icon: Icons.verified_user_outlined,
    action: OwnerProfileAction.termsPrivacy,
    iconTint: AppColors.accent,
  ),
  OwnerProfileOptionItem(
    title: 'Switch Role',
    subtitle: 'Return to role selection for user mode access',
    icon: Icons.swap_horiz_rounded,
    action: OwnerProfileAction.switchRole,
    iconTint: AppColors.primary,
  ),
];

const ownerSessionOptions = <OwnerProfileOptionItem>[
  OwnerProfileOptionItem(
    title: 'Logout',
    subtitle: 'Exit the current UI-only owner session',
    icon: Icons.logout_rounded,
    action: OwnerProfileAction.logout,
    iconTint: AppColors.danger,
    isDestructive: true,
  ),
];
