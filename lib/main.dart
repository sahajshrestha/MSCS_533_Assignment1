import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Measures Converter',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color.fromARGB(255, 58, 77, 183),
        ),
      ),
      home: const MyHomePage(title: 'Measures Converter'),
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});
  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  final TextEditingController _controller = TextEditingController();
  String _fromUnit = 'Meters';
  String _toUnit = 'Kilometers';
  String _result = '';

  final Map<String, List<String>> unitGroups = {
    'Meters': ['Feet', 'Kilometers', 'Miles'],
    'Kilometers': ['Meters', 'Miles', 'Feet'],
    'Miles': ['Kilometers', 'Meters', 'Feet'],
    'Feet': ['Meters', 'Kilometers', 'Miles'],
    'Kilograms': ['Pounds'],
    'Pounds': ['Kilograms'],
  };

  double convert(String from, String to, double value) {
    // Distance conversions
    if (from == 'Meters' && to == 'Kilometers') return value / 1000;
    if (from == 'Meters' && to == 'Feet') return value * 3.28084;
    if (from == 'Meters' && to == 'Miles') return value / 1609.34;

    if (from == 'Kilometers' && to == 'Meters') return value * 1000;
    if (from == 'Kilometers' && to == 'Feet') return value * 3280.84;
    if (from == 'Kilometers' && to == 'Miles') return value / 1.60934;

    if (from == 'Miles' && to == 'Kilometers') return value * 1.60934;
    if (from == 'Miles' && to == 'Meters') return value * 1609.34;
    if (from == 'Miles' && to == 'Feet') return value * 5280;

    if (from == 'Feet' && to == 'Meters') return value / 3.28084;
    if (from == 'Feet' && to == 'Kilometers') return value / 3280.84;
    if (from == 'Feet' && to == 'Miles') return value / 5280;

    // Weight conversions
    if (from == 'Kilograms' && to == 'Pounds') return value * 2.20462;
    if (from == 'Pounds' && to == 'Kilograms') return value / 2.20462;

    return value; // same unit
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: Text(widget.title),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Value input
            const Text('Value', style: TextStyle(fontSize: 16)),
            TextField(
              controller: _controller,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                border: OutlineInputBorder(),
                hintText: 'Enter value',
              ),
            ),
            const SizedBox(height: 16),

            // From dropdown
            const Text('From', style: TextStyle(fontSize: 16)),
            DropdownButton<String>(
              value: _fromUnit,
              items: unitGroups.keys
                  .map(
                    (unit) => DropdownMenuItem(value: unit, child: Text(unit)),
                  )
                  .toList(),
              onChanged: (value) {
                setState(() {
                  _fromUnit = value!;
                  _toUnit = unitGroups[_fromUnit]![0]; // default first option
                });
              },
            ),
            const SizedBox(height: 16),

            // To dropdown
            const Text('To', style: TextStyle(fontSize: 16)),
            DropdownButton<String>(
              value: _toUnit,
              items: unitGroups[_fromUnit]!
                  .map(
                    (unit) => DropdownMenuItem(value: unit, child: Text(unit)),
                  )
                  .toList(),
              onChanged: (value) {
                setState(() {
                  _toUnit = value!;
                });
              },
            ),
            const SizedBox(height: 16),

            // Convert button
            ElevatedButton(
              onPressed: () {
                double value = double.tryParse(_controller.text) ?? 0;
                double converted = convert(_fromUnit, _toUnit, value);
                setState(() {
                  _result =
                      '$value $_fromUnit are ${converted.toStringAsFixed(2)} $_toUnit';
                });
              },
              child: const Text('Convert'),
            ),
            const SizedBox(height: 16),

            // Result
            if (_result.isNotEmpty)
              Text(
                _result,
                style: const TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
          ],
        ),
      ),
    );
  }
}
