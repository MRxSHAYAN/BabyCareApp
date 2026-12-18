import 'dart:async';
import 'package:flutter/material.dart';
import 'package:babycare/features/auth/auth_screen.dart';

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
          MaterialPageRoute(builder: (_) => const AuthScreen()),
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
            // Logo icon
            Container(
              width: 80,
              height: 80,
              decoration: BoxDecoration(
                color: const Color(0xFFEEF4FB),
                borderRadius: BorderRadius.circular(24),
              ),
              child: const Icon(
                Icons.child_care_rounded,
                size: 44,
                color: Color(0xFF568BC6),
              ),
            ),
            const SizedBox(height: 20),
            RichText(
              text: const TextSpan(
                style: TextStyle(
                  fontSize: 40,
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
                    style: TextStyle(color: Color(0xFF1A1D1F)),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 8),
            const Text(
              'Everything your baby needs',
              style: TextStyle(
                fontSize: 14,
                color: Color(0xFF8A929E),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

