import 'dart:math';

import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

void main() => runApp(const MyApp());

class MyApp extends StatefulWidget {
  const MyApp({super.key});
  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  var leftDiceNumber = 3;
  var rightDiceNumber = 6;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Dice',
      home: Scaffold(
          backgroundColor: Colors.red,
          appBar: AppBar(
              backgroundColor: Colors.red,
              title: Center(
                child: Text(
                  'Dice',
                  style: GoogleFonts.pacifico(
                    color: Colors.white,
                    fontSize: 20,
                  ),
                ),
              )),
          body: Row(children: <Widget>[
            Expanded(
              flex: 1,
              child: TextButton(
                onPressed: () {
                  setState(() {
                    leftDiceNumber = Random().nextInt(6) + 1;
                    print(leftDiceNumber);
                  });
                },
                child: Image.asset('images/dice$leftDiceNumber.png'),
              ),
            ),
            Expanded(
              flex: 1,
              child: TextButton(
                onPressed: () {
                  setState(() {
                    rightDiceNumber = Random().nextInt(6) + 1;
                  });
                },
                child: Image.asset('images/dice$rightDiceNumber.png'),
              ),
            ),
          ])),
    );
  }
}
