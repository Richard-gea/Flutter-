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
      home: const UsingControllerPage(),
    );
  }
}

class UsingControllerPage extends StatefulWidget {
  const UsingControllerPage({super.key});

  @override
  State<UsingControllerPage> createState() => _UsingControllerPageState();
}

class _UsingControllerPageState extends State<UsingControllerPage> {
  final TextEditingController _usernameController = TextEditingController();
  String _submittedValue = '';

  @override
  void initState() {
    super.initState();

    // Listen to changes with the controller (no onChanged on TextField)
    _usernameController.addListener(() {
      setState(() {}); // just to update the check icon color / etc.
    });
  }

  @override
  void dispose() {
    _usernameController.dispose();
    super.dispose();
  }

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
                'Using Controller',
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            const SizedBox(height: 32),

            // TextField using controller
            TextField(
              controller: _usernameController,
              maxLength: 5,
              decoration: InputDecoration(
                labelText: 'Username',
                prefixIcon: const Icon(Icons.person),
                suffixIcon: Icon(
                  Icons.check_circle,
                  color: _usernameController.text.isEmpty
                      ? Colors.grey
                      : Colors.green,
                ),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(30),
                ),
              ),
            ),

            const SizedBox(height: 16),

            // Submit button: reads value from controller
            Center(
              child: ElevatedButton(
                onPressed: _usernameController.text.isEmpty
                    ? null
                    : () {
                        setState(() {
                          _submittedValue = _usernameController.text;
                        });
                      },
                child: const Text('Submit'),
              ),
            ),

            const SizedBox(height: 24),

            // Result text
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
