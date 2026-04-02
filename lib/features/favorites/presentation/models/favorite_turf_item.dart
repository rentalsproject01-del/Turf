import 'package:flutter/material.dart';

class FavoriteTurfItem {
  const FavoriteTurfItem({
    required this.id,
    required this.name,
    required this.location,
    required this.category,
    required this.rating,
    required this.pricePerHour,
    required this.distance,
    required this.imageUrl,
    required this.accentColor,
    required this.available,
    required this.savedLabel,
  });

  final String id;
  final String name;
  final String location;
  final String category;
  final double rating;
  final double pricePerHour;
  final String distance;
  final String imageUrl;
  final Color accentColor;
  final bool available;
  final String savedLabel;
}
