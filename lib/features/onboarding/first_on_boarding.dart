import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:wishbin/shared/custom_button.dart';
import 'package:wishbin/shared/custom_text.dart';

class FirstOnBoardingView extends StatelessWidget {
  const FirstOnBoardingView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 8),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Gap(100),
            const CustomText(
              text: "Discover Your \nFavorites",
              size: 32,

              align: TextAlign.center,
            ),
            const Gap(30),
            Image.asset("assets/onboarding/first.png"),
            Gap(30),
            CustomText(
              text:
                  'Explore a world of products, discover new '
                  'favorites, and find inspiration for everything '
                  'you love, all in one place.',
              size: 16,
              weight: FontWeight.w400,
              align: TextAlign.center,
            ),
            Gap(40),
            CustomButton(onPressed: () {}, label: "Next", color: Colors.white),
          ],
        ),
      ),
    );
  }
}
