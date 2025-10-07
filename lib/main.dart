import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Contact Page',
      home: Scaffold(
        backgroundColor: Colors.green,
        appBar: AppBar(
            backgroundColor: Colors.green,
            title: Center(
              child: Text(
                'Contact Page',
                style: GoogleFonts.pacifico(
                  color: Colors.white,
                  fontSize: 20,
                ),
              ),
            )),
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: <Widget>[
              const CircleAvatar(
                radius: 50,
                backgroundImage: AssetImage('images/profile.jpeg'),
              ),
              const SizedBox(height: 20),
              Text(
                "Richard Geagea",
                style: GoogleFonts.pacifico(
                  fontSize: 24,
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 10),
              Text(
                "Flutter Developer",
                style: GoogleFonts.openSans(
                  fontSize: 16,
                  color: Colors.white70,
                  letterSpacing: 2.5,
                ),
              ),
              Container(
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(8),
                  ),
                  width: 300,
                  margin:
                      const EdgeInsets.symmetric(vertical: 5, horizontal: 5),
                  padding: const EdgeInsets.all(10),
                  child: Row(
                    children: [
                      Icon(Icons.phone, color: Colors.teal.shade700),
                      const SizedBox(width: 20),
                      Text(
                        "+961 71 1234567",
                        style: GoogleFonts.sourceSerif4(
                          fontSize: 15,
                          color: Colors.black87,
                          decoration: TextDecoration.none,
                        ),
                      )
                    ],
                  )),
              Container(
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(8),
                  ),
                  width: 300,
                  margin:
                      const EdgeInsets.symmetric(vertical: 10, horizontal: 25),
                  padding: const EdgeInsets.all(10),
                  child: Row(
                    children: [
                      Icon(Icons.email, color: Colors.teal.shade700),
                      const SizedBox(width: 20),
                      Text(
                        "richard@example.com",
                        style: GoogleFonts.sourceSerif4(
                          fontSize: 15,
                          color: Colors.black87,
                          decoration: TextDecoration.none,
                        ),
                      )
                    ],
                  ))
            ],
          ),
        ),
      ),
    );
  }
}
