import 'package:flutter/material.dart';

class OwnerProfileData {
  const OwnerProfileData({
    required this.ownerName,
    required this.businessName,
    required this.email,
    required this.phone,
    required this.cityLabel,
    required this.businessLabel,
    required this.joinedLabel,
    required this.avatarLabel,
    required this.stats,
  });

  final String ownerName;
  final String businessName;
  final String email;
  final String phone;
  final String cityLabel;
  final String businessLabel;
  final String joinedLabel;
  final String avatarLabel;
  final List<OwnerProfileQuickStat> stats;
}

class OwnerProfileQuickStat {
  const OwnerProfileQuickStat({required this.label, required this.value});

  final String label;
  final String value;
}

enum OwnerProfileAction {
  editBusinessProfile,
  myTurf,
  manageSlots,
  ownerBookings,
  earnings,
  payoutSettings,
  notifications,
  helpSupport,
  termsPrivacy,
  switchRole,
  logout,
}

class OwnerProfileOptionItem {
  const OwnerProfileOptionItem({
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
  final OwnerProfileAction action;
  final Color iconTint;
  final bool isDestructive;
}
