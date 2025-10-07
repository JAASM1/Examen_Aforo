import 'package:flutter/material.dart';

class MaxCapacity extends StatefulWidget {
  final ValueChanged<int> onCapacitySet;
  final int currentCapacity;
  const MaxCapacity({
    super.key,
    required this.onCapacitySet,
    required this.currentCapacity,
  });

  @override
  State<MaxCapacity> createState() => _MaxCapacityState();
}

class _MaxCapacityState extends State<MaxCapacity> {
  final TextEditingController _controller = TextEditingController();
  final FocusNode _focusNode = FocusNode();

  @override
  void initState() {
    super.initState();
    _controller.text = widget.currentCapacity.toString();
  }

  @override
  void didUpdateWidget(covariant MaxCapacity oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.currentCapacity != oldWidget.currentCapacity) {
      _controller.text = widget.currentCapacity.toString();
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    _focusNode.dispose();
    super.dispose();
  }

  void _applyCapacity() {
    final String text = _controller.text;
    if (text.isNotEmpty) {
      final int? newCapacity = int.tryParse(text);
      if (newCapacity != null && newCapacity > 0) {
        widget.onCapacitySet(newCapacity);
        _focusNode.unfocus();
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Ingresa un nuevo valido y positivo')),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: Row(
        spacing: 8,
        children: [
          Expanded(
            child: TextField(
              controller: _controller,
              focusNode: _focusNode,
              keyboardType: TextInputType.number,
              decoration: InputDecoration(
                labelText: 'Capacidad maxima',
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
                hintText: 'Ej. 100',
              ),
              onSubmitted: (_) => _applyCapacity(),
            ),
          ),
          ElevatedButton(
            onPressed: _applyCapacity,
            style: ElevatedButton.styleFrom(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 15),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(8.0),
              ),
            ),
            child: const Text('Aplicar', style: TextStyle(fontSize: 16)),
          ),
        ],
      ),
    );
  }
}
