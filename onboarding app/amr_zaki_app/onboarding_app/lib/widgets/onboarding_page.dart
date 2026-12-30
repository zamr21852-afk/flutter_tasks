import 'package:flutter/material.dart';
import '../models/onboarding_model.dart';
import '../resources/app_colors.dart';

class OnboardingPage extends StatelessWidget {
  final OnboardingModel page;

  const OnboardingPage({
    super.key,
    required this.page,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          page.title,
          style: const TextStyle(
            color: AppColors.primaryBlack,
            fontSize: 28,
            fontWeight: FontWeight.w800,
            letterSpacing: 0.5,
          ),
        ),
        const SizedBox(height: 20),
        Expanded(
          child: Image.asset(
            page.imagePath,
            width: double.infinity,
            fit: BoxFit.cover,
          ),
        ),
        const SizedBox(height: 20),
        Text(
          page.description,
          style: const TextStyle(
            color: AppColors.textGrey,
            fontSize: 14,
            height: 1.5,
          ),
        ),
      ],
    );
  }
}
