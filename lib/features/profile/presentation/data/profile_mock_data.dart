import 'package:flutter/material.dart';

import '../../../../app/theme/app_colors.dart';
import '../models/profile_models.dart';

const mockUserProfile = UserProfileData(
  name: 'Arjun Mehta',
  email: 'arjun.mehta@example.com',
  phone: '+91 98765 43210',
  membershipLabel: 'Pro Player',
  joinedLabel: 'Joined August 2024',
  homeCity: 'Bangalore, Karnataka',
  avatarLabel: 'AM',
  stats: [
    ProfileQuickStat(label: 'Bookings', value: '12'),
    ProfileQuickStat(label: 'Upcoming', value: '4'),
    ProfileQuickStat(label: 'Favorites', value: '4'),
  ],
);

const accountOptions = <ProfileOptionItem>[
  ProfileOptionItem(
    title: 'Edit Profile',
    subtitle: 'Name, email, phone',
    icon: Icons.edit_outlined,
    action: ProfileOptionAction.editProfile,
    iconTint: AppColors.primary,
  ),
  ProfileOptionItem(
    title: 'My Bookings',
    subtitle: 'Upcoming and history',
    icon: Icons.calendar_month_rounded,
    action: ProfileOptionAction.myBookings,
    iconTint: AppColors.primary,
  ),
  ProfileOptionItem(
    title: 'Favorites',
    subtitle: 'Saved venues',
    icon: Icons.favorite_outline_rounded,
    action: ProfileOptionAction.favorites,
    iconTint: AppColors.accent,
  ),
  ProfileOptionItem(
    title: 'Notifications',
    subtitle: 'Reminders and updates',
    icon: Icons.notifications_none_rounded,
    action: ProfileOptionAction.notifications,
    iconTint: Color(0xFF38BDF8),
  ),
  ProfileOptionItem(
    title: 'Payment Methods',
    subtitle: 'Cards and wallets',
    icon: Icons.account_balance_wallet_outlined,
    action: ProfileOptionAction.paymentMethods,
    iconTint: Color(0xFF8B5CF6),
  ),
];

const supportOptions = <ProfileOptionItem>[
  ProfileOptionItem(
    title: 'Help & Support',
    subtitle: 'Help center',
    icon: Icons.help_outline_rounded,
    action: ProfileOptionAction.helpSupport,
    iconTint: AppColors.primary,
  ),
  ProfileOptionItem(
    title: 'Terms & Privacy',
    subtitle: 'Terms and privacy',
    icon: Icons.verified_user_outlined,
    action: ProfileOptionAction.termsPrivacy,
    iconTint: AppColors.accent,
  ),
  ProfileOptionItem(
    title: 'Switch Role',
    subtitle: 'Owner mode',
    icon: Icons.swap_horiz_rounded,
    action: ProfileOptionAction.switchRole,
    iconTint: Color(0xFF38BDF8),
  ),
];

const sessionOptions = <ProfileOptionItem>[
  ProfileOptionItem(
    title: 'Logout',
    subtitle: 'Sign out',
    icon: Icons.logout_rounded,
    action: ProfileOptionAction.logout,
    iconTint: AppColors.danger,
    isDestructive: true,
  ),
];
