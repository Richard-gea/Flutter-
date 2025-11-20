import 'package:flutter/material.dart';
//tp3 (a) (b)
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

  void showToast(int number) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text("You selected the course #$number"),
        duration: const Duration(seconds: 2),
        backgroundColor: Colors.green,
      ),
    );
  }
  void showToasts(String courseName) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text("You selected the course $courseName"),
        duration: const Duration(seconds: 2),
        backgroundColor: Colors.green,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Courses")),
      body: Column(
        children: [
          RadioListTile<int>(
            title: const Text("XML"),
            subtitle: const Text("Course 1"),
            value: 1,
            groupValue: selectedCourse,
            onChanged: (value) {
              setState(() {
                selectedCourse = value!;
              });
             // showToast(value!);
             showToasts("XML");
             
            },
          ),
          RadioListTile<int>(
            title: const Text("PHP"),
            subtitle: const Text("Course 2"),
            value: 2,
            groupValue: selectedCourse,
            onChanged: (value) {
              setState(() {
                selectedCourse = value!;
              });
              showToast(value!);
            },
          ),
          RadioListTile<int>(
            title: const Text("C#"),
            subtitle: const Text("Course 3"),
            value: 3,
            groupValue: selectedCourse,
            onChanged: (value) {
              setState(() {
                selectedCourse = value!;
              });
              showToast(value!);
            },
          ),
        ],
      ),
    );
  }
}
