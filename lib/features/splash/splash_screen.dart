import 'dart:async';
import 'package:flutter/material.dart';
import '../home/screen/home_screen.dart'; // update this path to match your HomeScreen file

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    Timer(const Duration(seconds: 3), () {
      if (mounted) {
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (context) => const HomeScreen()),
        );
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            RichText(
              text: const TextSpan(
                style: TextStyle(
                  fontSize: 46,
                  fontWeight: FontWeight.w800,
                  letterSpacing: -0.5,
                ),
                children: [
                  TextSpan(
                    text: 'Baby',
                    style: TextStyle(color: Color(0xFF568BC6)),
                  ),
                  TextSpan(
                    text: 'Care',
                    style: TextStyle(color: Color(0xFFB8D4F5)),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 8),
            const Text(
              'SOFTNESS YOU CAN TRUST',
              style: TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w500,
                color: Color(0xFF1A1D1F),
                letterSpacing: 3.2,
              ),
            ),
          ],
        ),
      ),
    );
  }
}