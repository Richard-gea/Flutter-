// N1
import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Edit Text',
      home: const EditTextOnChangePage(),
    );
  }
}

class EditTextOnChangePage extends StatefulWidget {
  const EditTextOnChangePage({super.key});

  @override
  State<EditTextOnChangePage> createState() => _EditTextOnChangePageState();
}

class _EditTextOnChangePageState extends State<EditTextOnChangePage> {
  String _currentValue = '';
  String _submittedValue = '';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Edit Text'),
      ),
      body: Container(
        color: const Color(0xFFFFF0F5), // light pink background
        padding: const EdgeInsets.all(24.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const SizedBox(height: 16),
            const Center(
              child: Text(
                'Using onChange',
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            const SizedBox(height: 32),

            // TextField
            TextField(
              maxLength: 5, // shows 0/5 in the bottom-right
              onChanged: (value) {
                setState(() {
                  _currentValue = value; // get value by onChange
                });
              },
              decoration: InputDecoration(
                labelText: 'Username',
                prefixIcon: const Icon(Icons.person),
                suffixIcon: Icon(
                  Icons.check_circle,
                  color: _currentValue.isEmpty ? Colors.grey : Colors.green,
                ),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(30),
                ),
              ),
            ),

            const SizedBox(height: 16),

            // Submit button
            Center(
              child: ElevatedButton(
                onPressed: _currentValue.isEmpty
                    ? null
                    : () {
                        setState(() {
                          _submittedValue = _currentValue;
                        });
                      },
                child: const Text('Submit'),
              ),
            ),

            const SizedBox(height: 24),

            // Text showing result
            Center(
              child: Text(
                _submittedValue.isEmpty
                    ? 'No Value Entered'
                    : 'Entered Value: $_submittedValue',
                style: const TextStyle(fontSize: 16),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
