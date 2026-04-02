import 'package:flutter/material.dart';

class AmbientOrb extends StatelessWidget {
  const AmbientOrb({super.key, required this.diameter, required this.color});

  final double diameter;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return IgnorePointer(
      child: Container(
        width: diameter,
        height: diameter,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: color.withValues(alpha: 0.14),
          boxShadow: [
            BoxShadow(
              color: color.withValues(alpha: 0.28),
              blurRadius: diameter * 0.55,
              spreadRadius: diameter * 0.1,
            ),
          ],
        ),
      ),
    );
  }
}
