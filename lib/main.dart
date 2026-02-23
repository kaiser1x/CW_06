import 'package:flutter/material.dart';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    const MaterialColor purpleSwatch = Colors.deepPurple;

    return MaterialApp(
      title: 'Rocket Launch Controller',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primarySwatch: purpleSwatch,
        scaffoldBackgroundColor: const Color(0xFFF6F3FF), // light purple tint
      ),
      home: const CounterWidget(),
    );
  }
}

class CounterWidget extends StatefulWidget {
  const CounterWidget({super.key});

  @override
  State<CounterWidget> createState() => _CounterWidgetState();
}

class _CounterWidgetState extends State<CounterWidget> {
  int _counter = 0;

  static const int _min = 0;
  static const int _max = 100;

  Color _statusColor(int value) {
    if (value == 0) return Colors.red;
    if (value <= 50) return Colors.orange;
    return Colors.green;
  }

  void _ignite() {
    setState(() {
      if (_counter < _max) _counter++;
    });
  }

  void _decrement() {
    setState(() {
      if (_counter > _min) _counter--;
    });
  }

  void _reset() {
    setState(() {
      _counter = 0;
    });
  }

  @override
  Widget build(BuildContext context) {
    final Color panelColor = _statusColor(_counter);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Rocket Launch Controller'),
        backgroundColor: Colors.deepPurple,
      ),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Center(
            child: Container(
              padding: const EdgeInsets.symmetric(vertical: 22, horizontal: 36),
              decoration: BoxDecoration(
                color: Colors.white,
                border: Border.all(color: panelColor, width: 3),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Text(
                _counter == _max ? 'LIFTOFF!' : '$_counter',
                style: TextStyle(
                  fontSize: 50,
                  fontWeight: FontWeight.bold,
                  color: panelColor,
                ),
              ),
            ),
          ),

          const SizedBox(height: 22),

          Slider(
            min: _min.toDouble(),
            max: _max.toDouble(),
            value: _counter.toDouble(),
            onChanged: (double value) {
              setState(() {
                _counter = value.toInt();
              });
            },
            activeColor: Colors.deepPurple,
            inactiveColor: Colors.deepPurple.shade100,
          ),

          const SizedBox(height: 14),

          ElevatedButton.icon(
            onPressed: _ignite,
            icon: const Icon(Icons.local_fire_department),
            label: const Text('Ignite'),
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.deepPurple,
              foregroundColor: Colors.white,
            ),
          ),

          const SizedBox(height: 12),

          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              OutlinedButton.icon(
                onPressed: _decrement,
                icon: const Icon(Icons.remove),
                label: const Text('Decrement'),
                style: OutlinedButton.styleFrom(
                  foregroundColor: Colors.deepPurple,
                  side: const BorderSide(color: Colors.deepPurple),
                ),
              ),
              const SizedBox(width: 12),
              OutlinedButton.icon(
                onPressed: _reset,
                icon: const Icon(Icons.refresh),
                label: const Text('Reset'),
                style: OutlinedButton.styleFrom(
                  foregroundColor: Colors.deepPurple,
                  side: const BorderSide(color: Colors.deepPurple),
                ),
              ),
            ],
          ),

          const SizedBox(height: 18),

          Text(
            'Safety checks: decrement stops at 0 • ignite stops at 100',
            style: TextStyle(color: Colors.grey.shade700),
          ),
        ],
      ),
    );
  }
}