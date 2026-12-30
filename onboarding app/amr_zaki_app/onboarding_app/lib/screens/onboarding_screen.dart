import 'package:flutter/material.dart';
import '../constants/onboarding_data.dart';
import '../widgets/onboarding_footer.dart';
import '../widgets/onboarding_header.dart';
import '../widgets/onboarding_page.dart';
import 'home_screen.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  int _currentIndex = 0;

  void _handleNext() {
    final isLastPage = _currentIndex == OnboardingData.pages.length - 1;
    if (isLastPage) {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_) => const HomeScreen()),
      );
    } else {
      setState(() {
        _currentIndex++;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final currentPage = OnboardingData.pages[_currentIndex];

    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 24),
          child: Column(
            children: [
              OnboardingHeader(pageNumber: currentPage.pageNumber),
              const SizedBox(height: 16),
              Expanded(child: OnboardingPage(page: currentPage)),
              const SizedBox(height: 24),
              OnboardingFooter(
                currentIndex: _currentIndex,
                totalPages: OnboardingData.pages.length,
                onNextPressed: _handleNext,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
