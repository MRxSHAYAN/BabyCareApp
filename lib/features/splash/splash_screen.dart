import 'dart:async';
import 'package:flutter/material.dart';
import 'package:babycare/features/home/screen/home_screen.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    Timer(const Duration(seconds: 2), () {
      if (mounted) {
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (_) => const HomeScreen()),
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
                  fontSize: 52,
                  fontWeight: FontWeight.w800,
                  letterSpacing: -1,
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
            const SizedBox(height: 10),
            const Text(
              'SOFTNESS YOU CAN TRUST',
              style: TextStyle(
                fontSize: 11,
                fontWeight: FontWeight.w500,
                color: Color(0xFF8A929E),
                letterSpacing: 4,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
