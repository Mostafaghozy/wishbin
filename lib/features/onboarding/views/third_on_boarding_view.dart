import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:wishbin/shared/custom_button.dart';
import 'package:wishbin/shared/custom_text.dart';

class ThirdOnBoardingView extends StatelessWidget {
  const ThirdOnBoardingView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 8),
        child: Center(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Gap(150),
              const CustomText(
                text: "Share Your Wishes, \nGet What You Love",
                size: 32,
                align: TextAlign.center,
              ),
              const Gap(120),
              const CustomText(
                text:
                    "Share your wishlists with friends and \nfamily so they know exactly what you’d \nlove to receive. No more guessing or \nduplicate gifts.",
                size: 18,
                weight: FontWeight.w600,
                align: TextAlign.center,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
