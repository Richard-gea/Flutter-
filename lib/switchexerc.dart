import 'package:flutter/material.dart';
import 'package:flutter_switch/flutter_switch.dart'; // For FlutterSwitch

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Exercise 5 - Switches',
      theme: ThemeData(primarySwatch: Colors.pink),
      home: const SwitchExercise(),
    );
  }
}

class SwitchExercise extends StatefulWidget {
  const SwitchExercise({super.key});

  @override
  State<SwitchExercise> createState() => _SwitchExerciseState();
}

class _SwitchExerciseState extends State<SwitchExercise> {
  bool normalSwitch = false;
  bool listTileSwitch = false;
  bool flutterSwitch = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Exercise 5: Switch Widgets'),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            // 1️⃣ Simple Switch
            const Text(
              '1️⃣ Simple Switch:',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),
            Row(
              children: [
                Switch(
                  activeColor: Colors.pink,
                  inactiveThumbColor: Colors.grey,
                  value: normalSwitch,
                  onChanged: (bool value) {
                    setState(() {
                      normalSwitch = value;
                    });
                  },
                ),
                Text(
                  normalSwitch ? "ON" : "OFF",
                  style: TextStyle(
                      fontSize: 18,
                      color: normalSwitch ? Colors.green : Colors.red),
                ),
              ],
            ),

         

            // 2️⃣ SwitchListTile
            const Text(
              '2️⃣ SwitchListTile:',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),
            SwitchListTile(
              title: const Text('Dark Mode'),
              subtitle: const Text('Toggle between light and dark theme'),
              secondary: const Icon(Icons.dark_mode, color: Colors.pink),
              activeColor: Colors.pink,
              value: listTileSwitch,
              onChanged: (bool value) {
                setState(() {
                  listTileSwitch = value;
                });
              },
            ),
            Text(
              listTileSwitch ? '🌙 Dark Mode Enabled' : '☀️ Light Mode Enabled',
              style: const TextStyle(fontSize: 16),
            ),

            const Divider(thickness: 1, height: 30),

            // 3️⃣ FlutterSwitch (custom, fancy switch)
            const Text(
              '3️⃣ FlutterSwitch (from package):',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),
            FlutterSwitch(
              activeColor: Colors.pink,
              inactiveColor: Colors.grey.shade400,
              width: 80.0,
              height: 40.0,
              toggleSize: 30.0,
              borderRadius: 25.0,
              padding: 6.0,
              value: flutterSwitch,
              onToggle: (val) {
                setState(() {
                  flutterSwitch = val;
                });
              },
            ),
            const SizedBox(height: 10),
            Text(
              flutterSwitch ? '🟢 Switch ON' : '🔴 Switch OFF',
              style: const TextStyle(fontSize: 16),
            ),
          ],
        ),
      ),
    );
  }
}
