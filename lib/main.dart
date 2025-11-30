import 'package:flutter/material.dart';
import 'screens/home_screen.dart';

void main() {
  runApp(SimpleEventApp());
}

class SimpleEventApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Simple Event App',
      theme: ThemeData(
        primarySwatch: Colors.green,
      ),
      home: HomeScreen(),
    );
  }
}
