import 'package:flutter/material.dart';
import '../resources/app_colors.dart';

class OnboardingFooter extends StatelessWidget {
  final int currentIndex;
  final int totalPages;
  final VoidCallback onNextPressed;

  const OnboardingFooter({
    super.key,
    required this.currentIndex,
    required this.totalPages,
    required this.onNextPressed,
  });

  @override
  Widget build(BuildContext context) {
    final isLastPage = currentIndex == totalPages - 1;

    return Column(
      children: [
        SizedBox(
          width: double.infinity,
          height: 52,
          child: ElevatedButton(
            onPressed: onNextPressed,
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.primaryBlack,
              foregroundColor: AppColors.background,
              shape: const RoundedRectangleBorder(borderRadius: BorderRadius.zero),
            ),
            child: Text(
              isLastPage ? 'START SHOPPING' : 'NEXT',
              style: const TextStyle(
                fontWeight: FontWeight.w700,
                letterSpacing: 1.2,
              ),
            ),
          ),
        ),
        const SizedBox(height: 18),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: List.generate(totalPages, (index) {
            final isActive = index == currentIndex;
            return AnimatedContainer(
              duration: const Duration(milliseconds: 300),
              curve: Curves.easeInOut,
              margin: const EdgeInsets.symmetric(horizontal: 4),
              width: isActive ? 22 : 8,
              height: 6,
              color: isActive ? AppColors.primaryBlack : AppColors.indicatorInactive,
            );
          }),
        ),
      ],
    );
  }
}
