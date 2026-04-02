import 'package:flutter/material.dart';

class OwnerDashboardStat {
  const OwnerDashboardStat({
    required this.label,
    required this.value,
    required this.icon,
    required this.iconColor,
    required this.gradientColors,
  });

  final String label;
  final String value;
  final IconData icon;
  final Color iconColor;
  final List<Color> gradientColors;
}

class OwnerQuickAction {
  const OwnerQuickAction({
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.accentColor,
  });

  final String title;
  final String subtitle;
  final IconData icon;
  final Color accentColor;
}

class OwnerBookingSummary {
  const OwnerBookingSummary({
    required this.customerName,
    required this.timeLabel,
    required this.statusLabel,
    required this.amountLabel,
    required this.sportLabel,
  });

  final String customerName;
  final String timeLabel;
  final String statusLabel;
  final String amountLabel;
  final String sportLabel;
}

class OwnerManagedTurfPreview {
  const OwnerManagedTurfPreview({
    required this.name,
    required this.location,
    required this.surfaceLabel,
    required this.openHours,
    required this.imageUrl,
  });

  final String name;
  final String location;
  final String surfaceLabel;
  final String openHours;
  final String imageUrl;
}

class OwnerEarningsSnapshot {
  const OwnerEarningsSnapshot({
    required this.todayLabel,
    required this.weekLabel,
    required this.monthLabel,
  });

  final String todayLabel;
  final String weekLabel;
  final String monthLabel;
}

class OwnerAvailabilitySnapshot {
  const OwnerAvailabilitySnapshot({
    required this.openSlotsLabel,
    required this.peakWindowLabel,
    required this.utilizationLabel,
  });

  final String openSlotsLabel;
  final String peakWindowLabel;
  final String utilizationLabel;
}
