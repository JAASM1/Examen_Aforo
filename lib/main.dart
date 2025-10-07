import 'package:examen/components/control_buttons.dart';
import 'package:examen/components/event_history.dart';
import 'package:examen/components/ferry_image.dart';
import 'package:examen/components/max_capacity.dart';
import 'package:examen/components/status_panel.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Control de Aforo',
      theme: ThemeData(
        primarySwatch: Colors.blue,
        visualDensity: VisualDensity.adaptivePlatformDensity,
        appBarTheme: const AppBarTheme(
          backgroundColor: Colors.blueAccent,
          foregroundColor: Colors.white,
          titleTextStyle: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
        ),
        cardTheme: CardThemeData(
          elevation: 4,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          margin: const EdgeInsets.all(8),
        ),
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.blue,
            foregroundColor: Colors.white,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(8),
            ),
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
            textStyle: const TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
        inputDecorationTheme: InputDecorationTheme(
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(8.0),
            borderSide: const BorderSide(color: Colors.blueAccent),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(8.0),
            borderSide: const BorderSide(color: Colors.blue, width: 2.0),
          ),
          labelStyle: const TextStyle(color: Colors.blueGrey),
          hintStyle: TextStyle(color: Colors.grey[400]),
          floatingLabelBehavior: FloatingLabelBehavior.auto,
        ),
      ),
      home: const AforoControl(),
    );
  }
}

class AforoControl extends StatefulWidget {
  const AforoControl({super.key});

  @override
  State<AforoControl> createState() => _AforoControlState();
}

class _AforoControlState extends State<AforoControl> {
  int _maxCapacity = 0;
  int _currentAforo = 0;
  final List<String> _eventHistory = [];

  void _setMaxCapacity(int newCapacity) {
    setState(() {
      _maxCapacity = newCapacity;
      // Asegurarse de que el aforo actual no exceda la nueva capacidad
      if (_currentAforo > _maxCapacity) {
        _currentAforo = _maxCapacity;
      }
      _addEvent('Capacidad máxima establecida en: $_maxCapacity');
    });
  }

  void _incrementDecrementAforo(int value) {
    setState(() {
      int newAforo = _currentAforo + value;

      // Validar que el aforo no baje de 0
      if (newAforo < 0) {
        newAforo = 0;
        _addEvent('Intento de aforo negativo, se mantiene en 0.');
      }

      // Validar que el aforo no supere la capacidad máxima
      if (_maxCapacity > 0 && newAforo > _maxCapacity) {
        newAforo = _maxCapacity;
        _addEvent(
          'Intento de superar la capacidad máxima, se mantiene en $_maxCapacity.',
        );
      }

      if (newAforo != _currentAforo) {
        final String action = value > 0 ? 'Entraron' : 'Salieron';
        _addEvent('$action ${value.abs()} → Aforo: $newAforo/$_maxCapacity');
        _currentAforo = newAforo;
      }
    });
  }

  void _resetAforo() {
    setState(() {
      _currentAforo = 0;
      _addEvent('Aforo Reiniciado → Aforo: 0/$_maxCapacity');
    });
  }

  void _addEvent(String event) {
    final now = DateTime.now();
    final time =
        "${now.hour.toString().padLeft(2, '0')}:${now.minute.toString().padLeft(2, '0')}:${now.second.toString().padLeft(2, '0')}";
    _eventHistory.add('[$time] $event');
  }

  @override
  void initState() {
    super.initState();
    //eventos iniciales para la demostración
    _addEvent('App iniciada.');
    _addEvent('Bienvenido al control de aforo.');
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Control de Aforo - Ferry Isla Mujeres'),
        backgroundColor: Colors.blueAccent,
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          spacing: 10,
          children: [
            const FerryImage(),
            MaxCapacity(
              onCapacitySet: _setMaxCapacity,
              currentCapacity: _maxCapacity,
            ),
            StatusPanel(currentAforo: _currentAforo, maxCapacity: _maxCapacity),
            ControlButtons(
              onIncrementDecrement: _incrementDecrementAforo,
              onReset: _resetAforo,
            ),
            EventHistory(events: _eventHistory),
          ],
        ),
      ),
    );
  }
}
