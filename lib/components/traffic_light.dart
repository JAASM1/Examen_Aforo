import 'package:flutter/material.dart';

class TrafficLight extends StatelessWidget {
  final double percentage;
  const TrafficLight({super.key, required this.percentage});

  Color _getLightColor() {
    if (percentage >= 0.90) {
      return Colors.red;
    } else if (percentage >= 0.60) {
      return Colors.yellow;
    } else {
      return Colors.green;
    }
  }

  @override
  Widget build(BuildContext context) {
    final Color color = _getLightColor();
    return Container(
      width: 30,
      height: 30,
      decoration: BoxDecoration(
        color: color,
        shape: BoxShape.circle,
        boxShadow: [
          BoxShadow(
            color: color.withValues(alpha: 0.6),
            blurRadius: 8,
            spreadRadius: 2,
          ),
        ],
      ),
    );
  }
}
