import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: UsingControllerValidatedPage(),
    );
  }
}

class UsingControllerValidatedPage extends StatefulWidget {
  const UsingControllerValidatedPage({super.key});

  @override
  State<UsingControllerValidatedPage> createState() =>
      _UsingControllerValidatedPageState();
}

class _UsingControllerValidatedPageState
    extends State<UsingControllerValidatedPage> {
  final TextEditingController _usernameController = TextEditingController();
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  String _submittedValue = '';

  @override
  void initState() {
    super.initState();
    // just to rebuild when the text changes (so color / button state update)
    _usernameController.addListener(() {
      setState(() {});
    });
  }

  @override
  void dispose() {
    _usernameController.dispose();
    super.dispose();
  }

  String? _usernameValidator(String? value) {
    if (value == null || value.isEmpty) {
      return "Can't be empty";
    }
    if (value.length < 5) {
      return 'Too short';
    }
    return null; // valid
  }

  OutlineInputBorder _buildBorder(Color color) {
    return OutlineInputBorder(
      borderRadius: BorderRadius.circular(30),
      borderSide: BorderSide(color: color, width: 2),
    );
  }

  @override
  Widget build(BuildContext context) {
    final bool isValid = _usernameValidator(_usernameController.text) == null;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Edit Text'),
      ),
      body: Container(
        color: const Color(0xFFFFF0F5),
        padding: const EdgeInsets.all(24.0),
        child: Form(
          key: _formKey,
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

              // TextFormField with controller + validator
              TextFormField(
                controller: _usernameController,
                maxLength: 5,
                autovalidateMode: AutovalidateMode.onUserInteraction,
                validator: _usernameValidator,
                decoration: InputDecoration(
                  labelText: 'Username',
                  prefixIcon: const Icon(Icons.person),
                  suffixIcon: Icon(
                    Icons.check_circle,
                    color: isValid ? Colors.green : Colors.red,
                  ),
                  enabledBorder: _buildBorder(
                      isValid ? Colors.blue : Colors.red), // normal state
                  focusedBorder: _buildBorder(
                      isValid ? Colors.blue : Colors.red), // focused
                  errorBorder: _buildBorder(Colors.red),
                  focusedErrorBorder: _buildBorder(Colors.red),
                ),
              ),

              const SizedBox(height: 16),

              // Submit button (enabled only when valid)
              Center(
                child: ElevatedButton(
                  onPressed: isValid
                      ? () {
                          if (_formKey.currentState!.validate()) {
                            setState(() {
                              _submittedValue = _usernameController.text;
                            });
                          }
                        }
                      : null,
                  child: const Text('Submit'),
                ),
              ),

              const SizedBox(height: 24),

              Center(
                child: Text(
                  _submittedValue.isEmpty
                      ? 'No Value Entered'
                      : _submittedValue,
                  style: const TextStyle(fontSize: 16),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
