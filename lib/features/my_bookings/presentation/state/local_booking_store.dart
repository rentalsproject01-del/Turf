import 'dart:collection';

import 'package:flutter/material.dart';

import '../data/my_bookings_mock_data.dart';
import '../models/booking_item.dart';

final LocalBookingStore bookingStore = LocalBookingStore._seeded();

class LocalBookingStore extends ChangeNotifier {
  LocalBookingStore._({
    required List<BookingItem> initialBookings,
    required int bookingSequence,
  }) : _bookings = List<BookingItem>.of(initialBookings),
       _bookingSequence = bookingSequence;

  factory LocalBookingStore._seeded() {
    return LocalBookingStore._(
      initialBookings: myBookingsMockData,
      bookingSequence: _resolveInitialSequence(myBookingsMockData),
    );
  }

  final List<BookingItem> _bookings;
  int _bookingSequence;

  UnmodifiableListView<BookingItem> get bookings =>
      UnmodifiableListView(_bookings);

  List<BookingItem> bookingsForStatus(BookingStatus status) {
    return _bookings
        .where((booking) => booking.status == status)
        .toList(growable: false);
  }

  int countFor(BookingStatus status) {
    return _bookings.where((booking) => booking.status == status).length;
  }

  BookingItem? get nextUpcomingBooking {
    for (final booking in _bookings) {
      if (booking.status == BookingStatus.upcoming) {
        return booking;
      }
    }

    return null;
  }

  BookingItem createBooking({
    required String turfId,
    required String turfName,
    required String location,
    required String category,
    required String bookingDateLabel,
    required String slotLabel,
    required int amountPaid,
    required String imageUrl,
    required Color accentColor,
  }) {
    final booking = BookingItem(
      id: _nextBookingId(),
      turfId: turfId,
      turfName: turfName,
      location: location,
      category: category,
      bookingDateLabel: bookingDateLabel,
      slotLabel: slotLabel,
      amountPaid: amountPaid,
      status: BookingStatus.upcoming,
      imageUrl: imageUrl,
      accentColor: accentColor,
    );

    _bookings.insert(0, booking);
    notifyListeners();

    return booking;
  }

  String _nextBookingId() {
    _bookingSequence += 1;
    return 'TRF-${_bookingSequence.toString().padLeft(4, '0')}';
  }

  static int _resolveInitialSequence(List<BookingItem> bookings) {
    var maxSequence = 2400;

    for (final booking in bookings) {
      final match = RegExp(r'(\d+)$').firstMatch(booking.id);
      final parsed = int.tryParse(match?.group(1) ?? '');
      if (parsed != null && parsed > maxSequence) {
        maxSequence = parsed;
      }
    }

    return maxSequence;
  }
}
