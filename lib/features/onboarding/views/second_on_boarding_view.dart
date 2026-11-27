import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:wishbin/shared/custom_button.dart';
import 'package:wishbin/shared/custom_text.dart';

class SecondOnBoardingView extends StatelessWidget {
  const SecondOnBoardingView({super.key});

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
                text: "A Wishlist for Every \nOccasion",
                size: 32,
                align: TextAlign.center,
              ),
              const Gap(120),
              const CustomText(
                text:
                    "Create personalised wishlists for \nbirthdays, weddings, special \ncelebrations, or simply things you’ve \nbeen dreaming of.",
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
