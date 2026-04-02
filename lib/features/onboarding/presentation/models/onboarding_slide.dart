import 'package:flutter/material.dart';

class OnboardingSlide {
  const OnboardingSlide({
    required this.eyebrow,
    required this.icon,
    required this.title,
    required this.description,
    required this.highlights,
    required this.gradientStart,
    required this.gradientEnd,
  });

  final String eyebrow;
  final IconData icon;
  final String title;
  final String description;
  final List<String> highlights;
  final Color gradientStart;
  final Color gradientEnd;
}
