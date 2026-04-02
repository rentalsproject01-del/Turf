import 'package:flutter/material.dart';

enum ManagedTurfStatus { active, maintenance, inactive }

class ManagedTurfItem {
  const ManagedTurfItem({
    required this.id,
    required this.name,
    required this.location,
    required this.category,
    required this.rating,
    required this.basePricePerHour,
    required this.status,
    required this.todayBookingsCount,
    required this.occupancyLabel,
    required this.imageUrl,
    required this.accentColor,
    required this.openHoursLabel,
  });

  final String id;
  final String name;
  final String location;
  final String category;
  final double rating;
  final double basePricePerHour;
  final ManagedTurfStatus status;
  final int todayBookingsCount;
  final String occupancyLabel;
  final String imageUrl;
  final Color accentColor;
  final String openHoursLabel;
}
