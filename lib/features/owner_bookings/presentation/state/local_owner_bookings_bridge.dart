import '../../../my_bookings/presentation/models/booking_item.dart';
import '../../../my_turf/presentation/models/managed_turf_item.dart';
import '../data/owner_bookings_mock_data.dart';
import '../models/owner_booking_item.dart';

class LocalOwnerBookingsBridge {
  const LocalOwnerBookingsBridge._();

  static List<BookingItem> filterSharedBookingsForManagedTurfs({
    required List<BookingItem> sharedBookings,
    required List<ManagedTurfItem> managedTurfs,
  }) {
    final managedTurfIds = managedTurfs.map((turf) => turf.id).toSet();
    final managedTurfNames = managedTurfs
        .map((turf) => _normalize(turf.name))
        .toSet();

    return sharedBookings
        .where(
          (booking) => _belongsToManagedTurf(
            booking: booking,
            managedTurfIds: managedTurfIds,
            managedTurfNames: managedTurfNames,
          ),
        )
        .toList(growable: false);
  }

  static List<OwnerBookingItem> buildVisibleBookings({
    required List<BookingItem> sharedBookings,
    required List<ManagedTurfItem> managedTurfs,
  }) {
    final runtimeBookings = filterSharedBookingsForManagedTurfs(
      sharedBookings: sharedBookings,
      managedTurfs: managedTurfs,
    ).map(_mapSharedBookingToOwnerBooking).toList(growable: false);

    return <OwnerBookingItem>[...runtimeBookings, ...ownerBookings];
  }

  static int countForStatus(
    List<OwnerBookingItem> bookings,
    OwnerBookingStatus status,
  ) {
    return bookings.where((booking) => booking.status == status).length;
  }

  static bool _belongsToManagedTurf({
    required BookingItem booking,
    required Set<String> managedTurfIds,
    required Set<String> managedTurfNames,
  }) {
    if (booking.turfId != null && managedTurfIds.contains(booking.turfId)) {
      return true;
    }

    return managedTurfNames.contains(_normalize(booking.turfName));
  }

  static OwnerBookingItem _mapSharedBookingToOwnerBooking(BookingItem booking) {
    return OwnerBookingItem(
      id: 'runtime-${booking.id}',
      customerName: 'Runtime player',
      phone: 'Prototype contact unavailable',
      turfName: booking.turfName,
      location: booking.location,
      bookingDateLabel: booking.bookingDateLabel,
      slotTimeLabel: booking.slotLabel,
      category: booking.category,
      amountLabel: _formatAmountLabel(booking.amountPaid),
      paymentStatusLabel: booking.amountPaid > 0 ? 'Paid locally' : 'Pending',
      status: _mapStatus(booking.status),
      reference: booking.id,
    );
  }

  static OwnerBookingStatus _mapStatus(BookingStatus status) {
    switch (status) {
      case BookingStatus.upcoming:
        return OwnerBookingStatus.upcoming;
      case BookingStatus.completed:
        return OwnerBookingStatus.completed;
      case BookingStatus.cancelled:
        return OwnerBookingStatus.cancelled;
    }
  }

  static String _formatAmountLabel(int amount) {
    final digits = amount.toString();
    final buffer = StringBuffer();

    for (var index = 0; index < digits.length; index += 1) {
      final reverseIndex = digits.length - index;
      buffer.write(digits[index]);
      if (reverseIndex > 1 && reverseIndex % 3 == 1) {
        buffer.write(',');
      }
    }

    return 'Rs ${buffer.toString()}';
  }

  static String _normalize(String value) =>
      value.trim().toLowerCase().replaceAll(RegExp(r'\s+'), ' ');
}
