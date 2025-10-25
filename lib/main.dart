import 'package:flutter/material.dart';
import 'package:toastification/toastification.dart';
// tostification
void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'SnackBar Demo',
      theme: ThemeData(
        primarySwatch: Colors.blue,
      ),
      home: const MyHomePage(),
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key});

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  void showSnackBar(
    String message, {
    Color backgroundColor = Colors.black87,
    Duration duration = const Duration(seconds: 2),
    SnackBarBehavior behavior = SnackBarBehavior.floating,
  }) {
    final snackBar = SnackBar(
      content: Text(
        message,
        style: const TextStyle(color: Colors.white),
      ),
      backgroundColor: backgroundColor,
      duration: duration,
      behavior: behavior,
    );
    ScaffoldMessenger.of(context).showSnackBar(snackBar);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('SnackBar Demo'),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Basic SnackBar exactly like your snippet
            ElevatedButton(
              onPressed: () {
                const snackdemo = SnackBar(
                  content: Text('This is a SnackBar'),
                );
                ScaffoldMessenger.of(context).showSnackBar(snackdemo);
              },
              child: const Text('Show Basic SnackBar'),
            ),
            const SizedBox(height: 20),
            // Success-style SnackBar with custom background color
            ElevatedButton(
              onPressed: () {
                showSnackBar(
                  'Saved successfully!',
                  backgroundColor: Colors.green,
                  duration: const Duration(seconds: 3),
                );
              },
              style: ElevatedButton.styleFrom(backgroundColor: Colors.green),
              child: const Text('Show Success SnackBar'),
            ),

            const SizedBox(height: 20),
            // Toastification: success toast
            ElevatedButton(
              onPressed: () {
                toastification.show(
                  context: context,
                  type: ToastificationType.success,
                  style: ToastificationStyle.flat,
                  title: const Text('Success'),
                  description: const Text('Operation completed successfully.'),
                  autoCloseDuration: const Duration(seconds: 3),
                  alignment: Alignment.bottomCenter,
                  showProgressBar: true,
                  icon: const Icon(Icons.check_circle, color: Colors.white),
                  backgroundColor: Colors.green.shade600,
                );
              },
              child: const Text('Show Success Toast'),
            ),

            const SizedBox(height: 20),
            // Toastification: error toast
            ElevatedButton(
              onPressed: () {
                toastification.show(
                  context: context,
                  type: ToastificationType.error,
                  title: const Text('Error'),
                  description: const Text('Something went wrong.'),
                  autoCloseDuration: const Duration(seconds: 4),
                  alignment: Alignment.bottomCenter,
                  showProgressBar: true,
                  icon: const Icon(Icons.error_outline, color: Colors.white),
                  backgroundColor: Colors.red.shade600,
                );
              },
              style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
              child: const Text('Show Error Toast',
                  style: TextStyle(color: Colors.white)),
            ),

            const SizedBox(height: 20),
            // Toastification: info toast at top
            ElevatedButton(
              onPressed: () {
                toastification.show(
                  context: context,
                  type: ToastificationType.info,
                  title: const Text('Heads up'),
                  description: const Text('This is an informational message.'),
                  autoCloseDuration: const Duration(seconds: 3),
                  alignment: Alignment.center,
                  style: ToastificationStyle.fillColored,
                  icon: const Icon(Icons.info_outline, color: Colors.white),
                );
              },
              child: const Text('Show Info Toast (Top)'),
            ),

            const SizedBox(height: 20),
            // Toastification: simple message, 2s, with icon
            ElevatedButton(
              onPressed: () {
                toastification.show(
                  context: context,
                  title: const Text('This is a toastification message'),
                  autoCloseDuration: const Duration(seconds: 2),
                  icon: const Icon(Icons.check_circle_outline),
                );
              },
              child: const Text('Show Simple Toastification (2s)'),
            ),

            const SizedBox(height: 20),
            // Toastification: full options per request
            ElevatedButton(
              onPressed: () {
                toastification.show(
                  context: context,
                  title: const Text('Toastification'),
                  description: const Text('Description of the toast message.'),
                  autoCloseDuration: const Duration(seconds: 2),
                  alignment: Alignment.center,
                  showProgressBar: true,
                  pauseOnHover: true,
                  closeOnClick: true,
                  dragToClose: true,
                  // Always show a close button
                  closeButtonShowType: CloseButtonShowType.always,
                  // Explicit check icon
                  icon: const Icon(Icons.check),
                  // Optional: choose a style/type to make it look nice
                  type: ToastificationType.success,
                  style: ToastificationStyle.flat,
                );
              },
              child: const Text('Show Full Toastification (center + options)'),
            ),
          ],
        ),
      ),
    );
  }
}
