import 'package:flutter/material.dart';

import '../../../../app/theme/app_colors.dart';
import '../models/owner_dashboard_models.dart';

const ownerDashboardStats = <OwnerDashboardStat>[
  OwnerDashboardStat(
    label: 'Today\'s Bookings',
    value: '8',
    icon: Icons.calendar_month_rounded,
    iconColor: AppColors.primary,
    gradientColors: [
      Color(0x3322C55E),
      Color(0x1AF4B942),
      AppColors.surfaceDarkAlt,
    ],
  ),
  OwnerDashboardStat(
    label: 'Today\'s Earnings',
    value: 'Rs 9.6k',
    icon: Icons.account_balance_wallet_rounded,
    iconColor: AppColors.accent,
    gradientColors: [
      Color(0x33F4B942),
      Color(0x1A22C55E),
      AppColors.surfaceDarkAlt,
    ],
  ),
  OwnerDashboardStat(
    label: 'Monthly Revenue',
    value: 'Rs 1.2L',
    icon: Icons.trending_up_rounded,
    iconColor: Color(0xFF38BDF8),
    gradientColors: [
      Color(0x2238BDF8),
      Color(0x1A1F8A4C),
      AppColors.surfaceDarkAlt,
    ],
  ),
  OwnerDashboardStat(
    label: 'Repeat Players',
    value: '34',
    icon: Icons.groups_rounded,
    iconColor: Color(0xFFFB7185),
    gradientColors: [
      Color(0x22FB7185),
      Color(0x1AF4B942),
      AppColors.surfaceDarkAlt,
    ],
  ),
];

const ownerQuickActions = <OwnerQuickAction>[
  OwnerQuickAction(
    title: 'Manage Slots',
    subtitle: 'Update today\'s availability',
    icon: Icons.schedule_rounded,
    accentColor: AppColors.primary,
  ),
  OwnerQuickAction(
    title: 'View Bookings',
    subtitle: 'Review confirmations and demand',
    icon: Icons.receipt_long_rounded,
    accentColor: AppColors.accent,
  ),
  OwnerQuickAction(
    title: 'Earnings',
    subtitle: 'Track payouts and revenue trends',
    icon: Icons.paid_rounded,
    accentColor: Color(0xFF38BDF8),
  ),
];

const ownerTodayBookings = <OwnerBookingSummary>[
  OwnerBookingSummary(
    customerName: 'Rahul Sharma',
    timeLabel: '6:00 AM - 7:00 AM',
    statusLabel: 'Confirmed',
    amountLabel: 'Rs 1,200',
    sportLabel: 'Football',
  ),
  OwnerBookingSummary(
    customerName: 'Priya Kumar',
    timeLabel: '5:00 PM - 6:00 PM',
    statusLabel: 'Confirmed',
    amountLabel: 'Rs 1,500',
    sportLabel: 'Box Cricket',
  ),
  OwnerBookingSummary(
    customerName: 'Amit Patel',
    timeLabel: '7:00 PM - 9:00 PM',
    statusLabel: 'Pending',
    amountLabel: 'Rs 3,000',
    sportLabel: 'Football',
  ),
];

const ownerManagedTurf = OwnerManagedTurfPreview(
  name: 'Green Valley Sports Arena',
  location: 'Koramangala, Bangalore',
  surfaceLabel: '7v7 Football Turf',
  openHours: 'Open today from 6:00 AM to 11:00 PM',
  imageUrl:
      'https://images.unsplash.com/photo-1759210720456-c9814f721479?crop=entropy&cs=tinysrgb&fit=max&fm=jpg&q=80&w=1080',
);

const ownerEarningsSnapshot = OwnerEarningsSnapshot(
  todayLabel: 'Rs 9.6k today',
  weekLabel: 'Rs 48k this week',
  monthLabel: 'Rs 1.2L this month',
);

const ownerAvailabilitySnapshot = OwnerAvailabilitySnapshot(
  openSlotsLabel: '11 open slots left',
  peakWindowLabel: 'Peak demand at 6 PM - 9 PM',
  utilizationLabel: '74% utilization forecast',
);
