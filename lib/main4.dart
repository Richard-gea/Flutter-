import 'package:flutter/material.dart';
// tp5 n4
void main() {
  runApp(const MaterialApp(
    home: RadioButtonApp(),
    debugShowCheckedModeBanner: false,
  ));
}

class RadioButtonApp extends StatefulWidget {
  const RadioButtonApp({super.key});

  @override
  State<RadioButtonApp> createState() => _RadioButtonAppState();
}

class _RadioButtonAppState extends State<RadioButtonApp> {
  int selectedOption = 0;
  String message = "Select one option:";

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Radio Button App")),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Text(
              message,
              style: const TextStyle(fontSize: 18),
            ),
            const Divider(height: 40),

            const Text(
              "Your Level:",
              style: TextStyle(fontWeight: FontWeight.bold),
            ),

            // Beginner
            RadioListTile<int>(
              title: const Text("Beginner"),
              value: 1,
              groupValue: selectedOption,
              onChanged: (value) {
                setState(() {
                  selectedOption = value!;
                  message = "Your level is: Beginner";
                });
              },
            ),

            // Advanced
            RadioListTile<int>(
              title: const Text("Advanced"),
              value: 2,
              groupValue: selectedOption,
              onChanged: (value) {
                setState(() {
                  selectedOption = value!;
                  message = "Your level is: Advanced";
                });
              },
            ),

            // Expert
            RadioListTile<int>(
              title: const Text("Expert"),
              value: 3,
              groupValue: selectedOption,
              onChanged: (value) {
                setState(() {
                  selectedOption = value!;
                  message = "Your level is: Expert";
                });
              },
            ),
          ],
        ),
      ),
    );
  }
}
