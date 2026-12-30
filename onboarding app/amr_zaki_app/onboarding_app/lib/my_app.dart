import 'package:flutter/material.dart';
import 'resources/app_colors.dart';
import 'screens/splash_screen.dart';

class StyledApp extends StatelessWidget {
  const StyledApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        scaffoldBackgroundColor: AppColors.background,
      ),
      home: const SplashScreen(),
    );
  }
}
