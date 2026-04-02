enum OwnerBookingStatus { upcoming, ongoing, completed, cancelled }

class OwnerBookingItem {
  const OwnerBookingItem({
    required this.id,
    required this.customerName,
    required this.phone,
    required this.turfName,
    required this.location,
    required this.bookingDateLabel,
    required this.slotTimeLabel,
    required this.category,
    required this.amountLabel,
    required this.paymentStatusLabel,
    required this.status,
    required this.reference,
  });

  final String id;
  final String customerName;
  final String phone;
  final String turfName;
  final String location;
  final String bookingDateLabel;
  final String slotTimeLabel;
  final String category;
  final String amountLabel;
  final String paymentStatusLabel;
  final OwnerBookingStatus status;
  final String reference;
}
