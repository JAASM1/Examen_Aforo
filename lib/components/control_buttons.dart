import 'package:flutter/material.dart';

class ControlButtons extends StatelessWidget {
  final Function(int) onIncrementDecrement;
  final VoidCallback onReset;

  const ControlButtons({
    super.key,
    required this.onIncrementDecrement,
    required this.onReset,
  });

  Widget _buildButton(String text, int value, Color color) {
    return Expanded(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 4.0),
        child: ElevatedButton(
          onPressed: () => onIncrementDecrement(value),
          style: ElevatedButton.styleFrom(
            backgroundColor: color,
            foregroundColor: Colors.white,
            padding: const EdgeInsets.symmetric(vertical: 15),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(8.0),
            ),
            textStyle: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
          child: Text(text),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Row(
          children: [
            _buildButton('+1', 1, Colors.blue),
            _buildButton('+2', 2, Colors.blue),
            _buildButton('+5', 5, Colors.blue),
          ],
        ),
        const SizedBox(height: 10),
        Row(
          children: [
            _buildButton('-1', -1, Colors.orange),
            _buildButton('-2', -2, Colors.orange),
            _buildButton('-5', -5, Colors.orange),
          ],
        ),
        const SizedBox(height: 10),
        SizedBox(
          width: double.infinity,
          child: ElevatedButton(
            onPressed: onReset,
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.blueGrey,
              foregroundColor: Colors.white,
              padding: const EdgeInsets.symmetric(vertical: 15),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(8.0),
              ),
              textStyle: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            child: const Text('Reiniciar Aforo'),
          ),
        ),
      ],
    );
  }
}