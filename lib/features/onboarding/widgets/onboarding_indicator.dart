import 'package:flutter/material.dart';
import 'package:wishbin/core/constants/app_colors.dart';

class OnboardingIndicator extends StatelessWidget {
  final int currentPage;
  final int pageCount;

  const OnboardingIndicator({
    super.key,
    required this.currentPage,
    this.pageCount = 3,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: List.generate(pageCount, (index) {
        final bool isActive = index == currentPage;

        return AnimatedContainer(
          duration: const Duration(milliseconds: 300),
          curve: Curves.easeInOut,
          margin: const EdgeInsets.symmetric(horizontal: 6),
          width: 48,
          height: 4,
          decoration: BoxDecoration(
            color: isActive ? AppColors.primary : const Color(0xFF84867E),
            borderRadius: BorderRadius.circular(90),
          ),
        );
      }),
    );
  }
}
