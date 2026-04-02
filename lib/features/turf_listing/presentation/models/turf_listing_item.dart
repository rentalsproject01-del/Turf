import 'package:flutter/material.dart';

class TurfListingItem {
  const TurfListingItem({
    required this.id,
    required this.name,
    required this.location,
    required this.category,
    required this.rating,
    required this.pricePerHour,
    required this.distance,
    required this.available,
    required this.imageUrl,
    required this.accentColor,
  });

  final String id;
  final String name;
  final String location;
  final String category;
  final double rating;
  final double pricePerHour;
  final String distance;
  final bool available;
  final String imageUrl;
  final Color accentColor;
}
