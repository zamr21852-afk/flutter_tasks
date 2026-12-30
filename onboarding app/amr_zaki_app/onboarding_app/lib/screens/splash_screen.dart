import 'dart:async';
import 'package:flutter/material.dart';
import '../resources/app_colors.dart';
import 'onboarding_screen.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    Timer(const Duration(seconds: 5), () {
      if (!mounted) return;
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_) => const OnboardingScreen()),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 32),
          child: Center(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'STYLED',
                  style: TextStyle(
                    color: AppColors.primaryBlack,
                    fontSize: 48,
                    fontWeight: FontWeight.w900,
                    letterSpacing: 3,
                    height: 1.0,
                  ),
                ),
                const SizedBox(height: 10),
                Container(
                  width: 110,
                  height: 6,
                  decoration: BoxDecoration(
                    color: AppColors.accent,
                    border: Border.all(
                      color: AppColors.primaryBlack,
                      width: 1.2,
                    ),
                  ),
                ),
                const SizedBox(height: 12),
                const Text(
                  'CONTEMPORARY ARCHIVE & BOUTIQUE',
                  style: TextStyle(
                    color: AppColors.primaryBlack,
                    fontSize: 11,
                    fontWeight: FontWeight.w600,
                    letterSpacing: 1.5,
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
