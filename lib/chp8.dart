import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
// If you want to use EmailValidator package instead of regex:
// 1) Add to pubspec.yaml: email_validator: ^2.1.17
// 2) Uncomment next line:
import 'package:email_validator/email_validator.dart';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: UserInputChapter8Demo(),
    );
  }
}

class UserInputChapter8Demo extends StatefulWidget {
  const UserInputChapter8Demo({super.key});

  @override
  State<UserInputChapter8Demo> createState() => _UserInputChapter8DemoState();
}

class _UserInputChapter8DemoState extends State<UserInputChapter8Demo> {
  // Controllers (TextEditingController)
  final usernameController = TextEditingController();
  // final restrictedController = TextEditingController();
  final titleController = TextEditingController();
  final emailController = TextEditingController();

  // Form key (TextFormField validation)
  final _formKey = GlobalKey<FormState>();





  @override
  void dispose() {
    usernameController.dispose();
    // restrictedController.dispose();
    titleController.dispose();
    emailController.dispose();
    super.dispose();
  }



  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("IN430 Chapter 8 - User Input")),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const Text("1) TextField + InputDecoration",
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
            const SizedBox(height: 8),
            TextField(
              controller: usernameController,
              onChanged: (_) => setState(() {}),
              decoration: InputDecoration(
                labelText: "Username",
                hintText: "Enter your username",
                prefixIcon: const Icon(Icons.person),
                suffixIcon: const Icon(Icons.check_circle),
                border: const OutlineInputBorder(),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(100),
                  borderSide: const BorderSide(),
                ),
                focusedBorder: const OutlineInputBorder(
                  borderSide: BorderSide(width: 5),
                ),
              ),
            ),

            const SizedBox(height: 24),
        
          

            const SizedBox(height: 24),
            const Text("3) Live validation with errorText",
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
            const SizedBox(height: 8),
            TextField(
              controller: titleController,
              maxLength: 5,
              decoration: InputDecoration(
                labelText: "Title",
                border: const OutlineInputBorder(),
               
              ),
              onChanged: (_) => setState(() {}),
            ),

            const SizedBox(height: 24),
            const Text("4) TextFormField + validator (Email)",
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
            const SizedBox(height: 8),
                          Form(
                key: _formKey,
                child: TextFormField(
                  controller: emailController,
                  autovalidateMode: AutovalidateMode.onUserInteraction, // auto validate
                  onChanged: (_) => setState(() {}), // update printed text below
                  decoration: const InputDecoration(
                    labelText: "Email",
                    hintText: "example@mail.com",
                    border: OutlineInputBorder(),
                  ),
                  validator: (value) {
                    final v = (value ?? "").trim();

                    if (v.isEmpty) return "Email is required";
                    if (v.length < 6) return "Too short (min 6)";
                    if (v.length > 40) return "Too long (max 40)";
                    if (!EmailValidator.validate(v)) return "Email is not valid";

                    return null; // valid
                  },
                ),
              ),

            

            const SizedBox(height: 16),
            // ElevatedButton(
            //   onPressed: _showValues,
            //   child: const Text("Show what I entered"),
            // ),

            const SizedBox(height: 16),
            Text(
              "${usernameController.text}\n"
              "${titleController.text}\n"
              "this is ${usernameController.text} email: ${emailController.text}",
              

              style: const TextStyle(fontSize: 15),
            ),
          ],
        ),
      ),
    );
  }
}
