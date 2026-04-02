import 'package:flutter/material.dart';

class SlotSelectionPageArgs {
  const SlotSelectionPageArgs({
    required this.turfId,
    required this.turfName,
    required this.location,
    required this.category,
    required this.imageUrl,
    required this.pricePerHour,
    required this.peakPricePerHour,
    required this.accentColor,
  });

  final String turfId;
  final String turfName;
  final String location;
  final String category;
  final String imageUrl;
  final int pricePerHour;
  final int peakPricePerHour;
  final Color accentColor;
}

class BookingConfirmationPageArgs {
  const BookingConfirmationPageArgs({
    required this.turfId,
    required this.turfName,
    required this.location,
    required this.category,
    required this.imageUrl,
    required this.accentColor,
    required this.bookingDateLabel,
    required this.slotLabel,
    required this.slotPrice,
  });

  final String turfId;
  final String turfName;
  final String location;
  final String category;
  final String imageUrl;
  final Color accentColor;
  final String bookingDateLabel;
  final String slotLabel;
  final int slotPrice;
}

enum SlotAvailabilityState { available, fewLeft, unavailable }

class SlotTimeOption {
  const SlotTimeOption({
    required this.id,
    required this.label,
    required this.price,
    required this.state,
    this.note,
  });

  final String id;
  final String label;
  final int price;
  final SlotAvailabilityState state;
  final String? note;

  bool get isBookable => state != SlotAvailabilityState.unavailable;
}

class SlotDateOption {
  const SlotDateOption({
    required this.date,
    required this.isToday,
    required this.slots,
  });

  final DateTime date;
  final bool isToday;
  final List<SlotTimeOption> slots;

  int get availableCount => slots.where((slot) => slot.isBookable).length;

  bool get isAvailable => availableCount > 0;
}
