import 'package:flutter/material.dart';

import '../../../../app/theme/app_colors.dart';
import '../models/managed_turf_item.dart';

const managedTurfFilters = <String>['All', 'Active', 'Maintenance', 'Inactive'];

const managedTurfItems = <ManagedTurfItem>[
  ManagedTurfItem(
    id: 'owner-turf-1',
    name: 'Green Valley Sports Arena',
    location: 'Koramangala, Bangalore',
    category: 'Football',
    rating: 4.8,
    basePricePerHour: 1200,
    status: ManagedTurfStatus.active,
    todayBookingsCount: 8,
    occupancyLabel: '74% occupied today',
    imageUrl:
        'https://images.unsplash.com/photo-1759210720456-c9814f721479?crop=entropy&cs=tinysrgb&fit=max&fm=jpg&q=80&w=1080',
    accentColor: AppColors.primary,
    openHoursLabel: 'Open today · 6:00 AM to 11:00 PM',
  ),
  ManagedTurfItem(
    id: 'owner-turf-2',
    name: 'Victory Box Cricket Arena',
    location: 'Indiranagar, Bangalore',
    category: 'Box Cricket',
    rating: 4.6,
    basePricePerHour: 1400,
    status: ManagedTurfStatus.maintenance,
    todayBookingsCount: 2,
    occupancyLabel: 'Maintenance block at 3 PM',
    imageUrl:
        'https://images.unsplash.com/photo-1758635957744-6ad5f3e2f7fb?crop=entropy&cs=tinysrgb&fit=max&fm=jpg&q=80&w=1080',
    accentColor: AppColors.accent,
    openHoursLabel: 'Limited availability today',
  ),
  ManagedTurfItem(
    id: 'owner-turf-3',
    name: 'Smash Indoor Courts',
    location: 'HSR Layout, Bangalore',
    category: 'Badminton',
    rating: 4.7,
    basePricePerHour: 900,
    status: ManagedTurfStatus.inactive,
    todayBookingsCount: 0,
    occupancyLabel: 'Temporarily hidden from bookings',
    imageUrl:
        'https://images.unsplash.com/photo-1624024834874-2a1611305604?crop=entropy&cs=tinysrgb&fit=max&fm=jpg&q=80&w=1080',
    accentColor: Color(0xFF38BDF8),
    openHoursLabel: 'Inactive until schedule review',
  ),
];
