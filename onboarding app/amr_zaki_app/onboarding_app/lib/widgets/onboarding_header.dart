import 'package:flutter/material.dart';
import '../resources/app_colors.dart';

class OnboardingHeader extends StatelessWidget {
  final String pageNumber;

  const OnboardingHeader({
    super.key,
    required this.pageNumber,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
          color: AppColors.primaryBlack,
          child: Text(
            pageNumber,
            style: const TextStyle(
              color: AppColors.background,
              fontWeight: FontWeight.w700,
              fontSize: 12,
            ),
          ),
        ),
      ],
    );
  }
}
