import 'package:flutter/material.dart';

class UserProfileData {
  const UserProfileData({
    required this.name,
    required this.email,
    required this.phone,
    required this.membershipLabel,
    required this.joinedLabel,
    required this.homeCity,
    required this.avatarLabel,
    required this.stats,
  });

  final String name;
  final String email;
  final String phone;
  final String membershipLabel;
  final String joinedLabel;
  final String homeCity;
  final String avatarLabel;
  final List<ProfileQuickStat> stats;
}

class ProfileQuickStat {
  const ProfileQuickStat({required this.label, required this.value});

  final String label;
  final String value;
}

enum ProfileOptionAction {
  editProfile,
  myBookings,
  favorites,
  notifications,
  paymentMethods,
  helpSupport,
  termsPrivacy,
  switchRole,
  logout,
}

class ProfileOptionItem {
  const ProfileOptionItem({
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.action,
    this.iconTint = Colors.white,
    this.isDestructive = false,
  });

  final String title;
  final String subtitle;
  final IconData icon;
  final ProfileOptionAction action;
  final Color iconTint;
  final bool isDestructive;
}
