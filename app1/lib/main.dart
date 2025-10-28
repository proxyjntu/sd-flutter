import 'package:flutter/material.dart';
import 'home_screen.dart'; // Import the HomeScreen
import 'second_screen.dart'; // Import the SecondScreen

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Named Routes Example',
      theme: ThemeData(primarySwatch: Colors.blue),
      // Define named routes
      initialRoute: '/', // Initial screen (home screen)
      routes: {
        '/': (context) => HomeScreen(), // Home Screen Route
        '/second': (context) => SecondScreen(), // Second Screen Route
      },
    );
  }
}
