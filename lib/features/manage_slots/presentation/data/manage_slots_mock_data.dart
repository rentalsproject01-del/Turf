import '../models/manage_slots_models.dart';

const manageSlotDateOptions = <ManageSlotDateOption>[
  ManageSlotDateOption(
    id: '2026-04-03',
    label: 'Today · Apr 3',
    shortLabel: 'Fri',
  ),
  ManageSlotDateOption(
    id: '2026-04-04',
    label: 'Tomorrow · Apr 4',
    shortLabel: 'Sat',
  ),
  ManageSlotDateOption(id: '2026-04-05', label: 'Apr 5', shortLabel: 'Sun'),
  ManageSlotDateOption(id: '2026-04-06', label: 'Apr 6', shortLabel: 'Mon'),
];

const manageSlotsByDate = <String, List<ManageSlotItem>>{
  '2026-04-03': [
    ManageSlotItem(
      id: '6am',
      timeLabel: '6:00 AM - 7:00 AM',
      note: 'Open for instant booking',
      status: ManageSlotStatus.available,
    ),
    ManageSlotItem(
      id: '7am',
      timeLabel: '7:00 AM - 8:00 AM',
      note: 'Rahul Sharma confirmed',
      status: ManageSlotStatus.booked,
    ),
    ManageSlotItem(
      id: '8am',
      timeLabel: '8:00 AM - 9:00 AM',
      note: 'Good morning demand window',
      status: ManageSlotStatus.peak,
    ),
    ManageSlotItem(
      id: '10am',
      timeLabel: '10:00 AM - 11:00 AM',
      note: 'Blocked for ground maintenance',
      status: ManageSlotStatus.blocked,
    ),
    ManageSlotItem(
      id: '12pm',
      timeLabel: '12:00 PM - 1:00 PM',
      note: 'Open and low demand',
      status: ManageSlotStatus.available,
    ),
    ManageSlotItem(
      id: '5pm',
      timeLabel: '5:00 PM - 6:00 PM',
      note: 'Corporate game reserved',
      status: ManageSlotStatus.booked,
    ),
    ManageSlotItem(
      id: '6pm',
      timeLabel: '6:00 PM - 7:00 PM',
      note: 'Prime pricing window',
      status: ManageSlotStatus.peak,
    ),
    ManageSlotItem(
      id: '8pm',
      timeLabel: '8:00 PM - 9:00 PM',
      note: 'Owner-held buffer slot',
      status: ManageSlotStatus.blocked,
    ),
  ],
  '2026-04-04': [
    ManageSlotItem(
      id: '6am',
      timeLabel: '6:00 AM - 7:00 AM',
      note: 'Weekend early demand',
      status: ManageSlotStatus.peak,
    ),
    ManageSlotItem(
      id: '8am',
      timeLabel: '8:00 AM - 9:00 AM',
      note: 'Available for public booking',
      status: ManageSlotStatus.available,
    ),
    ManageSlotItem(
      id: '10am',
      timeLabel: '10:00 AM - 11:00 AM',
      note: 'Maintenance review window',
      status: ManageSlotStatus.blocked,
    ),
    ManageSlotItem(
      id: '4pm',
      timeLabel: '4:00 PM - 5:00 PM',
      note: 'Priya Kumar confirmed',
      status: ManageSlotStatus.booked,
    ),
    ManageSlotItem(
      id: '7pm',
      timeLabel: '7:00 PM - 8:00 PM',
      note: 'Peak weekend slot',
      status: ManageSlotStatus.peak,
    ),
    ManageSlotItem(
      id: '9pm',
      timeLabel: '9:00 PM - 10:00 PM',
      note: 'Available for late-night bookings',
      status: ManageSlotStatus.available,
    ),
  ],
  '2026-04-05': [
    ManageSlotItem(
      id: '7am',
      timeLabel: '7:00 AM - 8:00 AM',
      note: 'Available',
      status: ManageSlotStatus.available,
    ),
    ManageSlotItem(
      id: '9am',
      timeLabel: '9:00 AM - 10:00 AM',
      note: 'League warm-up slot',
      status: ManageSlotStatus.peak,
    ),
    ManageSlotItem(
      id: '11am',
      timeLabel: '11:00 AM - 12:00 PM',
      note: 'Blocked for cleaning',
      status: ManageSlotStatus.blocked,
    ),
    ManageSlotItem(
      id: '6pm',
      timeLabel: '6:00 PM - 7:00 PM',
      note: 'Amit Patel confirmed',
      status: ManageSlotStatus.booked,
    ),
  ],
  '2026-04-06': [
    ManageSlotItem(
      id: '6am',
      timeLabel: '6:00 AM - 7:00 AM',
      note: 'Available',
      status: ManageSlotStatus.available,
    ),
    ManageSlotItem(
      id: '8am',
      timeLabel: '8:00 AM - 9:00 AM',
      note: 'Available',
      status: ManageSlotStatus.available,
    ),
    ManageSlotItem(
      id: '5pm',
      timeLabel: '5:00 PM - 6:00 PM',
      note: 'Peak office-hour demand',
      status: ManageSlotStatus.peak,
    ),
    ManageSlotItem(
      id: '7pm',
      timeLabel: '7:00 PM - 8:00 PM',
      note: 'Blocked for private event hold',
      status: ManageSlotStatus.blocked,
    ),
  ],
};
