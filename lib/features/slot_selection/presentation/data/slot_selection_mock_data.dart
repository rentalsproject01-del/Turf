import '../models/slot_selection_models.dart';

List<SlotDateOption> buildMockSlotDateOptions(
  SlotSelectionPageArgs turf, {
  DateTime? startDate,
}) {
  final baseDate = _normalizedDate(startDate ?? DateTime.now());
  final rotationSeed = _seedFromTurfId(turf.turfId);

  return List<SlotDateOption>.generate(6, (index) {
    final date = baseDate.add(Duration(days: index));
    final pattern =
        _slotPatterns[(rotationSeed + index) % _slotPatterns.length];

    return SlotDateOption(
      date: date,
      isToday: index == 0,
      slots: pattern
          .map(
            (template) => SlotTimeOption(
              id: '${date.year}${date.month}${date.day}-${template.id}',
              label: template.label,
              price: template.isPeak
                  ? turf.peakPricePerHour
                  : turf.pricePerHour,
              state: template.state,
              note: template.note,
            ),
          )
          .toList(growable: false),
    );
  });
}

int _seedFromTurfId(String turfId) {
  final parsed = int.tryParse(turfId);
  if (parsed != null) {
    return parsed.abs();
  }

  return turfId.codeUnits.fold<int>(0, (seed, code) => seed + code);
}

DateTime _normalizedDate(DateTime value) =>
    DateTime(value.year, value.month, value.day);

class _SlotTemplate {
  const _SlotTemplate({
    required this.id,
    required this.label,
    required this.isPeak,
    required this.state,
    this.note,
  });

  final String id;
  final String label;
  final bool isPeak;
  final SlotAvailabilityState state;
  final String? note;
}

const _slotPatterns = <List<_SlotTemplate>>[
  [
    _SlotTemplate(
      id: '06',
      label: '6:00 AM - 7:00 AM',
      isPeak: false,
      state: SlotAvailabilityState.available,
      note: 'Morning pick',
    ),
    _SlotTemplate(
      id: '07',
      label: '7:00 AM - 8:00 AM',
      isPeak: false,
      state: SlotAvailabilityState.unavailable,
      note: 'Booked',
    ),
    _SlotTemplate(
      id: '08',
      label: '8:00 AM - 9:00 AM',
      isPeak: false,
      state: SlotAvailabilityState.available,
      note: 'Good for warm-up',
    ),
    _SlotTemplate(
      id: '18',
      label: '6:00 PM - 7:00 PM',
      isPeak: true,
      state: SlotAvailabilityState.fewLeft,
      note: '2 left',
    ),
    _SlotTemplate(
      id: '19',
      label: '7:00 PM - 8:00 PM',
      isPeak: true,
      state: SlotAvailabilityState.unavailable,
      note: 'Booked',
    ),
    _SlotTemplate(
      id: '20',
      label: '8:00 PM - 9:00 PM',
      isPeak: true,
      state: SlotAvailabilityState.available,
      note: 'Prime hour',
    ),
  ],
  [
    _SlotTemplate(
      id: '06',
      label: '6:00 AM - 7:00 AM',
      isPeak: false,
      state: SlotAvailabilityState.fewLeft,
      note: '1 left',
    ),
    _SlotTemplate(
      id: '07',
      label: '7:00 AM - 8:00 AM',
      isPeak: false,
      state: SlotAvailabilityState.available,
      note: 'Trainer favorite',
    ),
    _SlotTemplate(
      id: '08',
      label: '8:00 AM - 9:00 AM',
      isPeak: false,
      state: SlotAvailabilityState.available,
      note: 'Instant confirm',
    ),
    _SlotTemplate(
      id: '17',
      label: '5:00 PM - 6:00 PM',
      isPeak: true,
      state: SlotAvailabilityState.available,
      note: 'After work',
    ),
    _SlotTemplate(
      id: '18',
      label: '6:00 PM - 7:00 PM',
      isPeak: true,
      state: SlotAvailabilityState.available,
      note: 'Popular',
    ),
    _SlotTemplate(
      id: '19',
      label: '7:00 PM - 8:00 PM',
      isPeak: true,
      state: SlotAvailabilityState.fewLeft,
      note: '2 left',
    ),
  ],
  [
    _SlotTemplate(
      id: '06',
      label: '6:00 AM - 7:00 AM',
      isPeak: false,
      state: SlotAvailabilityState.unavailable,
      note: 'Booked',
    ),
    _SlotTemplate(
      id: '07',
      label: '7:00 AM - 8:00 AM',
      isPeak: false,
      state: SlotAvailabilityState.unavailable,
      note: 'Booked',
    ),
    _SlotTemplate(
      id: '08',
      label: '8:00 AM - 9:00 AM',
      isPeak: false,
      state: SlotAvailabilityState.available,
      note: 'Open',
    ),
    _SlotTemplate(
      id: '17',
      label: '5:00 PM - 6:00 PM',
      isPeak: true,
      state: SlotAvailabilityState.fewLeft,
      note: '2 left',
    ),
    _SlotTemplate(
      id: '18',
      label: '6:00 PM - 7:00 PM',
      isPeak: true,
      state: SlotAvailabilityState.available,
      note: 'Popular',
    ),
    _SlotTemplate(
      id: '19',
      label: '7:00 PM - 8:00 PM',
      isPeak: true,
      state: SlotAvailabilityState.available,
      note: 'Prime hour',
    ),
  ],
  [
    _SlotTemplate(
      id: '06',
      label: '6:00 AM - 7:00 AM',
      isPeak: false,
      state: SlotAvailabilityState.available,
      note: 'Early bird',
    ),
    _SlotTemplate(
      id: '07',
      label: '7:00 AM - 8:00 AM',
      isPeak: false,
      state: SlotAvailabilityState.available,
      note: 'Best value',
    ),
    _SlotTemplate(
      id: '08',
      label: '8:00 AM - 9:00 AM',
      isPeak: false,
      state: SlotAvailabilityState.fewLeft,
      note: '1 left',
    ),
    _SlotTemplate(
      id: '18',
      label: '6:00 PM - 7:00 PM',
      isPeak: true,
      state: SlotAvailabilityState.unavailable,
      note: 'Booked',
    ),
    _SlotTemplate(
      id: '19',
      label: '7:00 PM - 8:00 PM',
      isPeak: true,
      state: SlotAvailabilityState.available,
      note: 'High demand',
    ),
    _SlotTemplate(
      id: '20',
      label: '8:00 PM - 9:00 PM',
      isPeak: true,
      state: SlotAvailabilityState.available,
      note: 'Prime hour',
    ),
  ],
  [
    _SlotTemplate(
      id: '06',
      label: '6:00 AM - 7:00 AM',
      isPeak: false,
      state: SlotAvailabilityState.unavailable,
      note: 'Booked',
    ),
    _SlotTemplate(
      id: '07',
      label: '7:00 AM - 8:00 AM',
      isPeak: false,
      state: SlotAvailabilityState.unavailable,
      note: 'Booked',
    ),
    _SlotTemplate(
      id: '08',
      label: '8:00 AM - 9:00 AM',
      isPeak: false,
      state: SlotAvailabilityState.unavailable,
      note: 'Booked',
    ),
    _SlotTemplate(
      id: '17',
      label: '5:00 PM - 6:00 PM',
      isPeak: true,
      state: SlotAvailabilityState.unavailable,
      note: 'Booked',
    ),
    _SlotTemplate(
      id: '18',
      label: '6:00 PM - 7:00 PM',
      isPeak: true,
      state: SlotAvailabilityState.unavailable,
      note: 'Booked',
    ),
    _SlotTemplate(
      id: '19',
      label: '7:00 PM - 8:00 PM',
      isPeak: true,
      state: SlotAvailabilityState.unavailable,
      note: 'Sold out',
    ),
  ],
];
