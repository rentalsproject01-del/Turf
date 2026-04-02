import 'package:flutter/material.dart';

import '../models/onboarding_slide.dart';

const onboardingSlides = <OnboardingSlide>[
  OnboardingSlide(
    eyebrow: 'Discover',
    icon: Icons.place_rounded,
    title: 'Discover nearby turfs',
    description:
        'Find the best sports venues near you with polished previews and live availability cues.',
    highlights: ['Location based', 'Venue details'],
    gradientStart: Color(0xFF1F8A4C),
    gradientEnd: Color(0xFF4ADE80),
  ),
  OnboardingSlide(
    eyebrow: 'Reserve',
    icon: Icons.calendar_month_rounded,
    title: 'Book slots instantly',
    description:
        'Choose your date, select a time, and move through booking in just a few taps.',
    highlights: ['Fast checkout', 'Flexible timing'],
    gradientStart: Color(0xFFF4B942),
    gradientEnd: Color(0xFFFB7185),
  ),
  OnboardingSlide(
    eyebrow: 'Manage',
    icon: Icons.access_time_filled_rounded,
    title: 'Manage bookings easily',
    description:
        'Track upcoming games, stay ready with reminders, and keep your sports routine on point.',
    highlights: ['Smart reminders', 'Booking history'],
    gradientStart: Color(0xFF22C55E),
    gradientEnd: Color(0xFF38BDF8),
  ),
];
