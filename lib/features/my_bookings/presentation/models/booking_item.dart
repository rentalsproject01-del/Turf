import 'package:flutter/material.dart';

enum BookingStatus { upcoming, completed, cancelled }

class BookingItem {
  const BookingItem({
    required this.id,
    this.turfId,
    required this.turfName,
    required this.location,
    required this.category,
    required this.bookingDateLabel,
    required this.slotLabel,
    required this.amountPaid,
    required this.status,
    required this.imageUrl,
    required this.accentColor,
  });

  final String id;
  final String? turfId;
  final String turfName;
  final String location;
  final String category;
  final String bookingDateLabel;
  final String slotLabel;
  final int amountPaid;
  final BookingStatus status;
  final String imageUrl;
  final Color accentColor;
}
