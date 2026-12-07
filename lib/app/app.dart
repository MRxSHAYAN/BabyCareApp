import 'package:flutter/material.dart';
import '../features/splash/splash_screen.dart';

class TheBabyCare extends StatelessWidget {
  const TheBabyCare({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'TheBabyCare',
      debugShowCheckedModeBanner: false,
      home: const SplashScreen(),
    );
  }
}