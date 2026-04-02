import 'package:flutter/material.dart';

class TurfDetail {
  const TurfDetail({
    required this.id,
    required this.name,
    required this.location,
    required this.category,
    required this.rating,
    required this.reviewCount,
    required this.pricePerHour,
    required this.peakPricePerHour,
    required this.distance,
    required this.available,
    required this.phoneNumber,
    required this.description,
    required this.openHours,
    required this.imageUrl,
    required this.accentColor,
    required this.amenities,
    required this.highlights,
    required this.availableSlots,
    required this.reviews,
  });

  final String id;
  final String name;
  final String location;
  final String category;
  final double rating;
  final int reviewCount;
  final double pricePerHour;
  final double peakPricePerHour;
  final String distance;
  final bool available;
  final String phoneNumber;
  final String description;
  final String openHours;
  final String imageUrl;
  final Color accentColor;
  final List<TurfAmenity> amenities;
  final List<String> highlights;
  final List<TurfSlot> availableSlots;
  final List<TurfReview> reviews;
}

class TurfAmenity {
  const TurfAmenity({required this.label, required this.icon});

  final String label;
  final IconData icon;
}

class TurfSlot {
  const TurfSlot({required this.time, required this.available});

  final String time;
  final bool available;
}

class TurfReview {
  const TurfReview({
    required this.name,
    required this.rating,
    required this.comment,
    required this.dateLabel,
  });

  final String name;
  final int rating;
  final String comment;
  final String dateLabel;
}
