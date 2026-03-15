import 'package:flutter/material.dart';
import 'splash_screen.dart';

void main() {
  runApp(FlavorFiestaApp());
}

class FlavorFiestaApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Flavor Fiesta',
      theme: ThemeData(
        primaryColor: Color(0xFFF57C00),
        fontFamily: 'Roboto',
      ),
      home: SplashScreen(),
    );
  }
}