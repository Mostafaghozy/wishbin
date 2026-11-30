import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:wishbin/core/constants/app_colors.dart';
import 'package:wishbin/shared/custom_button.dart';
import 'package:wishbin/shared/custom_text.dart';

class DoneView extends StatelessWidget {
  const DoneView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.only(left: 10, right: 10),
        child: Center(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              CircleAvatar(
                backgroundColor: AppColors.primary,
                radius: 70,
                child: Icon(Icons.check, size: 40, color: Colors.white),
              ),
              Gap(20),
              CustomText(
                text: "Password Reset Successful!",
                weight: FontWeight.bold,
                size: 24,
              ),
              Gap(10),
              CustomText(
                text:
                    "Your password has been updated successfully \nYou're all set!",
                weight: FontWeight.w400,
                size: 14,
                align: TextAlign.center,
              ),
              Gap(50),
              CustomButton(onPressed: () {}, label: "Go to Home"),
            ],
          ),
        ),
      ),
    );
  }
}
