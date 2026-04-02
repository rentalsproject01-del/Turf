import 'package:flutter/material.dart';

class ManageSlotsPageArgs {
  const ManageSlotsPageArgs({
    required this.turfId,
    required this.turfName,
    required this.location,
    required this.category,
    required this.basePricePerHour,
    required this.imageUrl,
    required this.accentColor,
  });

  final String turfId;
  final String turfName;
  final String location;
  final String category;
  final double basePricePerHour;
  final String imageUrl;
  final Color accentColor;
}

enum ManageSlotStatus { available, booked, blocked, peak }

class ManageSlotDateOption {
  const ManageSlotDateOption({
    required this.id,
    required this.label,
    required this.shortLabel,
  });

  final String id;
  final String label;
  final String shortLabel;
}

class ManageSlotItem {
  const ManageSlotItem({
    required this.id,
    required this.timeLabel,
    required this.note,
    required this.status,
  });

  final String id;
  final String timeLabel;
  final String note;
  final ManageSlotStatus status;

  ManageSlotItem copyWith({
    String? id,
    String? timeLabel,
    String? note,
    ManageSlotStatus? status,
  }) {
    return ManageSlotItem(
      id: id ?? this.id,
      timeLabel: timeLabel ?? this.timeLabel,
      note: note ?? this.note,
      status: status ?? this.status,
    );
  }
}
