import 'package:examen/components/traffic_light.dart';
import 'package:flutter/material.dart';

class StatusPanel extends StatelessWidget {
  final int currentAforo;
  final int maxCapacity;

  const StatusPanel({
    super.key,
    required this.currentAforo,
    required this.maxCapacity,
  });

  double _getPercentage() {
    if (maxCapacity == 0) return 0.0;
    return currentAforo / maxCapacity;
  }

  @override
  Widget build(BuildContext context) {
    final double percentage = _getPercentage();
    return Card(
      elevation: 4,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      margin: const EdgeInsets.symmetric(vertical: 10),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Aforo: $currentAforo / $maxCapacity',
                  style: const TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                TrafficLight(percentage: percentage),
              ],
            ),
            const SizedBox(height: 15),
            LinearProgressIndicator(
              value: percentage,
              minHeight: 10,
              borderRadius: BorderRadius.circular(5),
              backgroundColor: Colors.grey[300],
              valueColor: AlwaysStoppedAnimation<Color>(
                percentage >= 0.90
                    ? Colors.red
                    : percentage >= 0.60
                    ? Colors.yellow
                    : Colors.green,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              '${(percentage * 100).toStringAsFixed(1)}%',
              style: const TextStyle(fontSize: 16, color: Colors.grey),
            ),
          ],
        ),
      ),
    );
  }
}
