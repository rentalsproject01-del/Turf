import 'package:flutter/material.dart';

import '../../../../app/theme/app_colors.dart';
import '../models/booking_item.dart';

const myBookingsMockData = <BookingItem>[
  BookingItem(
    id: 'TRF-2401',
    turfName: 'Green Valley Sports Arena',
    location: 'Koramangala, Bangalore',
    category: 'Football',
    bookingDateLabel: 'Fri, Apr 4',
    slotLabel: '7:00 PM - 8:00 PM',
    amountPaid: 1652,
    status: BookingStatus.upcoming,
    imageUrl:
        'https://images.unsplash.com/photo-1759210720456-c9814f721479?crop=entropy&cs=tinysrgb&fit=max&fm=jpg&q=80&w=1080',
    accentColor: AppColors.primary,
  ),
  BookingItem(
    id: 'TRF-2402',
    turfName: 'Victory Sports Complex',
    location: 'Indiranagar, Bangalore',
    category: 'Football',
    bookingDateLabel: 'Sun, Apr 6',
    slotLabel: '6:00 AM - 7:00 AM',
    amountPaid: 1128,
    status: BookingStatus.upcoming,
    imageUrl:
        'https://images.unsplash.com/photo-1612607696387-f139f76bdd6c?crop=entropy&cs=tinysrgb&fit=max&fm=jpg&q=80&w=1080',
    accentColor: AppColors.primary,
  ),
  BookingItem(
    id: 'TRF-2338',
    turfName: 'Champions Cricket Academy',
    location: 'Whitefield, Bangalore',
    category: 'Cricket',
    bookingDateLabel: 'Wed, Mar 26',
    slotLabel: '5:00 PM - 6:00 PM',
    amountPaid: 1652,
    status: BookingStatus.completed,
    imageUrl:
        'https://images.unsplash.com/photo-1774600551660-1065d43c1587?crop=entropy&cs=tinysrgb&fit=max&fm=jpg&q=80&w=1080',
    accentColor: AppColors.accent,
  ),
  BookingItem(
    id: 'TRF-2321',
    turfName: 'Elite Badminton Center',
    location: 'HSR Layout, Bangalore',
    category: 'Badminton',
    bookingDateLabel: 'Mon, Mar 17',
    slotLabel: '8:00 PM - 9:00 PM',
    amountPaid: 966,
    status: BookingStatus.completed,
    imageUrl:
        'https://images.unsplash.com/photo-1624024834874-2a1611305604?crop=entropy&cs=tinysrgb&fit=max&fm=jpg&q=80&w=1080',
    accentColor: Color(0xFF38BDF8),
  ),
  BookingItem(
    id: 'TRF-2294',
    turfName: 'Premier Sports Hub',
    location: 'Marathahalli, Bangalore',
    category: 'Football',
    bookingDateLabel: 'Thu, Mar 13',
    slotLabel: '9:00 PM - 10:00 PM',
    amountPaid: 0,
    status: BookingStatus.cancelled,
    imageUrl:
        'https://images.unsplash.com/photo-1758635957744-6ad5f3e2f7fb?crop=entropy&cs=tinysrgb&fit=max&fm=jpg&q=80&w=1080',
    accentColor: AppColors.primary,
  ),
];
