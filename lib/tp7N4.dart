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
      initialRoute: '/',
      routes: {
        '/': (context) => const SourceScreen(),
        '/detail': (context) => const DetailScreen(),
      },
    );
  }
}

class SourceScreen extends StatelessWidget {
  const SourceScreen({super.key});

  @override
  Widget build(BuildContext context) {
    const String message = 'FlutterApp!';
    const int id = 12345;

    return Scaffold(
      appBar: AppBar(title: const Text('Source Screen')),
      body: Center(
        child: ElevatedButton(
          child: const Text('Go to Detail Screen'),
          onPressed: () {
            Navigator.pushNamed(
              context,
              '/detail',
              arguments: {
                'message': message,
                'id': id,
              },
            );
          },
        ),
      ),
    );
  }
}

class DetailScreen extends StatelessWidget {
  const DetailScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // read arguments from ModalRoute
    final args =
        ModalRoute.of(context)!.settings.arguments as Map<String, dynamic>;

    final String message = args['message'] as String;
    final int id = args['id'] as int;

    return Scaffold(
      appBar: AppBar(title: const Text('Detail Screen')),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text('Message: $message', style: const TextStyle(fontSize: 20)),
            const SizedBox(height: 8),
            Text('ID: $id', style: const TextStyle(fontSize: 20)),
            const SizedBox(height: 16),
            ElevatedButton(
              child: const Text('Back'),
              onPressed: () => Navigator.pop(context),
            ),
          ],
        ),
      ),
    );
  }
}
