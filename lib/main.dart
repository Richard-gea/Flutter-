import 'package:flutter/material.dart';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Car App',
      home: Scaffold(
        backgroundColor: Colors.white,
        appBar: AppBar(
            backgroundColor: Colors.grey[200],
            title: const Center(
              child: Text(
                'Car Rating Platform',
                style: TextStyle(
                  fontFamily: 'SourceSerif4',
                  color: Colors.black,
                  fontSize: 20,
                ),
              ),
            )),
        body: Center(
          child: Container(
            width: 800,
            height: 800,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                // First Column - Car Info
                Expanded(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: <Widget>[
                      Text(
                        "The new BMW 520i",
                        style: TextStyle(
                          fontFamily: 'SourceSerif4',
                          color: Colors.black,
                          fontSize: 20,
                        ),
                      ),
                      SizedBox(height: 10),
                      Text(
                        "A masterpiece of engineering and design!",
                        style: TextStyle(
                          fontFamily: 'sans-serif',
                          color: Colors.black,
                          fontSize: 16,
                        ),
                      ),
                      SizedBox(height: 15),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(Icons.star, color: Colors.yellow),
                          Icon(Icons.star, color: Colors.yellow),
                          Icon(Icons.star, color: Colors.yellow),
                          Icon(Icons.star_border, color: Colors.yellow),
                          Icon(Icons.star_border, color: Colors.yellow),
                          SizedBox(width: 10),
                          Text(
                            "185 Reviews",
                            style: TextStyle(
                              color: Colors.black,
                              fontSize: 14,
                            ),
                          ),
                        ],
                      ),
                      SizedBox(height: 20),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                        children: <Widget>[
                          Column(
                            children: [
                              Icon(Icons.speed, color: Colors.orange, size: 30),
                              SizedBox(height: 5),
                              Text(
                                "Top Speed:",
                                style: TextStyle(
                                  fontFamily: 'SourceSerif4',
                                  color: Colors.black,
                                  fontSize: 14,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              Text(
                                "230 km/h",
                                style: TextStyle(
                                  fontFamily: 'SourceSerif4',
                                  color: Colors.black,
                                  fontSize: 14,
                                ),
                              ),
                            ],
                          ),
                          Column(
                            children: [
                              Icon(Icons.timelapse,
                                  color: Colors.orange, size: 30),
                              SizedBox(height: 5),
                              Text(
                                "0-100 km/h:",
                                style: TextStyle(
                                  fontFamily: 'SourceSerif4',
                                  color: Colors.black,
                                  fontSize: 14,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              Text(
                                "7.9 sec",
                                style: TextStyle(
                                  fontFamily: 'SourceSerif4',
                                  color: Colors.black,
                                  fontSize: 14,
                                ),
                              ),
                            ],
                          ),
                          Column(
                            children: [
                              Icon(Icons.power, color: Colors.orange, size: 30),
                              SizedBox(height: 5),
                              Text(
                                "Power:",
                                style: TextStyle(
                                  fontFamily: 'SourceSerif4',
                                  color: Colors.black,
                                  fontSize: 14,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              Text(
                                "190 (hp)",
                                style: TextStyle(
                                  fontFamily: 'SourceSerif4',
                                  color: Colors.black,
                                  fontSize: 14,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                      SizedBox(height: 20),
                      Padding(
                        padding: EdgeInsets.symmetric(horizontal: 20),
                        child: Text(
                          "The BMW 5 series continues the concept of the \"New Luxury\": dynamic vehicles in a modern design, equipped with technological innovations, powerful engines and comfort features from the luxury class.",
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            fontFamily: 'SourceSerif4',
                            color: Colors.black87,
                            fontSize: 14,
                            height: 1.5,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                
                Expanded(
                  flex: 1,
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Image.asset(
                        "images/BMW_Car.jpg",
                        width: 350,
                        height: 250,
                        fit: BoxFit.cover,
                        errorBuilder: (context, error, stackTrace) {
                          return Icon(
                            Icons.directions_car,
                            size: 100,
                            color: Colors.grey[600],
                          );
                        },
                      ),
                      SizedBox(height: 10),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
