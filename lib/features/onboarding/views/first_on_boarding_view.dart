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
        padding: const EdgeInsets.symmetric(horizontal: 10),
        child: Center(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Gap(150),
              const CustomText(
                text: "Everything You Wish \nFor, In One Place",
                size: 32,
                align: TextAlign.center,
              ),
              const Gap(120),
              const CustomText(
                text:
                    "Save products you love from different \nonline stores and organise all your \nwishes in one place.",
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
