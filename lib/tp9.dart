import 'package:flutter/material.dart';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: DynamicNavigationPage(),
    );
  }
}

class DynamicNavigationPage extends StatefulWidget {
  const DynamicNavigationPage({super.key});

  @override
  State<DynamicNavigationPage> createState() => _DynamicNavigationPageState();
}

class _DynamicNavigationPageState extends State<DynamicNavigationPage> {
  int _currentIndex = 0;

  // Helper to build the centered ElevatedButton
  Widget _centerButton(String text) {
    return Center(
      child: ElevatedButton(
        onPressed: () {},
        child: Text(text),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    // Dynamic navigation list (array) containing the 3 ElevatedButtons
    final List<Widget> pages = [
      _centerButton("Home Page"),
      _centerButton("My Profile"),
      _centerButton("My Tools"),
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text("Dynamic Navigation"),
        centerTitle: false,
      ),

      // Access elements using index OR elementAt(index)
      body: pages[_currentIndex],
      // body: pages.elementAt(_currentIndex),

      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        onTap: (index) {
          setState(() => _currentIndex = index);
        },
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home),
            label: "Home",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person),
            label: "Profile",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.build),
            label: "Tools",
          ),
        ],
      ),
    );
  }
}
