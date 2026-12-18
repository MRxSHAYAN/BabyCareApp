import 'package:flutter/material.dart';
import 'package:babycare/features/splash/splash_screen.dart';

class TheBabyCare extends StatelessWidget {
  const TheBabyCare({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'BabyCare',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        scaffoldBackgroundColor: const Color(0xFFF4F6FA),
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF568BC6)),
        fontFamily: 'sans-serif',
      ),
      home: const SplashScreen(),
    );
  }
}

