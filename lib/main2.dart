import 'package:flutter/material.dart';
//TP5 N2
void main() {
  runApp(const MaterialApp(
    home: CoursesPage(),
    debugShowCheckedModeBanner: false,
  ));
}

class CoursesPage extends StatefulWidget {
  const CoursesPage({super.key});

  @override
  State<CoursesPage> createState() => _CoursesPageState();
}

class _CoursesPageState extends State<CoursesPage> {
  int selectedCourse = 1;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('M1 Courses'),
      ),
      body: Column(
        children: [
          RadioListTile<int>(
            title: const Text('IN430'),
            subtitle: const Text('Mobile Application'),
            value: 1,
            groupValue: selectedCourse,
            onChanged: (value) {
              setState(() {
                selectedCourse = value!;
              });
            },
          ),
          RadioListTile<int>(
            title: const Text('IN433'),
            subtitle: const Text('Multimedia Processing'),
            value: 2,
            groupValue: selectedCourse,
            onChanged: (value) {
              setState(() {
                selectedCourse = value!;
              });
            },
          ),
          RadioListTile<int>(
            title: const Text('IN442'),
            subtitle: const Text('GIS'),
            value: 3,
            groupValue: selectedCourse,
            onChanged: (value) {
              setState(() {
                selectedCourse = value!;
              });
            },
          ),
        ],
      ),
    );
  }
}

