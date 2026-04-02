import 'package:flutter/material.dart';

import '../models/turf_listing_item.dart';

const turfListingFilters = <String>[
  'All',
  'Football',
  'Cricket',
  'Badminton',
  'Available',
];

const turfListingItems = <TurfListingItem>[
  TurfListingItem(
    id: '1',
    name: 'Green Valley Sports Arena',
    location: 'Koramangala, Bangalore',
    category: 'Football',
    rating: 4.8,
    pricePerHour: 1200,
    distance: '2.1 km away',
    available: true,
    imageUrl:
        'https://images.unsplash.com/photo-1759210720456-c9814f721479?crop=entropy&cs=tinysrgb&fit=max&fm=jpg&q=80&w=1080',
    accentColor: Color(0xFF1F8A4C),
  ),
  TurfListingItem(
    id: '2',
    name: 'Victory Sports Complex',
    location: 'Indiranagar, Bangalore',
    category: 'Football',
    rating: 4.6,
    pricePerHour: 1000,
    distance: '3.4 km away',
    available: true,
    imageUrl:
        'https://images.unsplash.com/photo-1612607696387-f139f76bdd6c?crop=entropy&cs=tinysrgb&fit=max&fm=jpg&q=80&w=1080',
    accentColor: Color(0xFF1F8A4C),
  ),
  TurfListingItem(
    id: '3',
    name: 'Champions Cricket Academy',
    location: 'Whitefield, Bangalore',
    category: 'Cricket',
    rating: 4.7,
    pricePerHour: 1500,
    distance: '5.0 km away',
    available: false,
    imageUrl:
        'https://images.unsplash.com/photo-1774600551660-1065d43c1587?crop=entropy&cs=tinysrgb&fit=max&fm=jpg&q=80&w=1080',
    accentColor: Color(0xFFF4B942),
  ),
  TurfListingItem(
    id: '4',
    name: 'Elite Badminton Center',
    location: 'HSR Layout, Bangalore',
    category: 'Badminton',
    rating: 4.9,
    pricePerHour: 800,
    distance: '1.6 km away',
    available: true,
    imageUrl:
        'https://images.unsplash.com/photo-1624024834874-2a1611305604?crop=entropy&cs=tinysrgb&fit=max&fm=jpg&q=80&w=1080',
    accentColor: Color(0xFF38BDF8),
  ),
  TurfListingItem(
    id: '5',
    name: 'Premier Sports Hub',
    location: 'Marathahalli, Bangalore',
    category: 'Football',
    rating: 4.5,
    pricePerHour: 1100,
    distance: '4.8 km away',
    available: true,
    imageUrl:
        'https://images.unsplash.com/photo-1758635957744-6ad5f3e2f7fb?crop=entropy&cs=tinysrgb&fit=max&fm=jpg&q=80&w=1080',
    accentColor: Color(0xFF1F8A4C),
  ),
];
