import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:wishbin/features/auth/views/login_view.dart';
import 'package:wishbin/features/onboarding/views/first_on_boarding_view.dart';
import 'package:wishbin/features/onboarding/views/second_on_boarding_view.dart';
import 'package:wishbin/features/onboarding/views/third_on_boarding_view.dart';
import 'package:wishbin/features/onboarding/widgets/onboarding_indicator.dart';

import 'package:wishbin/shared/custom_button.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final PageController _pageController = PageController();

  int currentPage = 0;

  final List<Widget> pages = const [
    FirstOnBoardingView(),
    SecondOnBoardingView(),
    ThirdOnBoardingView(),
  ];

  void nextPage() {
    if (currentPage < pages.length - 1) {
      _pageController.nextPage(
        duration: const Duration(milliseconds: 400),
        curve: Curves.easeInOut,
      );
    } else {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => const LoginView()),
      );
    }
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          // Onboarding Pages
          Expanded(
            child: PageView(
              physics: const NeverScrollableScrollPhysics(),
              controller: _pageController,
              onPageChanged: (index) {
                setState(() {
                  currentPage = index;
                });
              },
              children: pages,
            ),
          ),

          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: CustomButton(
              onPressed: nextPage,
              label: "Next",
              color: Colors.white,
            ),
          ),

          Gap(40),

          // Onboarding Indicator
          Padding(
            padding: const EdgeInsets.only(bottom: 40),
            child: OnboardingIndicator(
              currentPage: currentPage,
              pageCount: pages.length,
            ),
          ),
        ],
      ),
    );
  }
}
