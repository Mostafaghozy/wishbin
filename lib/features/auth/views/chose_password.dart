import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:wishbin/core/constants/app_colors.dart';
import 'package:wishbin/features/auth/widgets/custom_form_filed.dart';
import 'package:wishbin/shared/custom_app_bar.dart';
import 'package:wishbin/shared/custom_button.dart';
import 'package:wishbin/shared/custom_text.dart';

class ChosePassword extends StatelessWidget {
  const ChosePassword({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: PreferredSize(
        preferredSize: const Size.fromHeight(kToolbarHeight),
        child: CustomAppBar(),
      ),
      body: Padding(
        padding: const EdgeInsets.only(left: 10, right: 10),
        child: Center(
          child: LayoutBuilder(
            builder: (context, constraints) {
              return SingleChildScrollView(
                child: ConstrainedBox(
                  constraints:
                      BoxConstraints(minHeight: constraints.maxHeight),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      CircleAvatar(
                        backgroundColor: AppColors.primary,
                        radius: 70,
                        child: CustomText(
                          text: "Logo",
                          color: Colors.white,
                          size: 20,
                        ),
                      ),
                      Gap(20),
                      CustomText(
                        text: "Chose Your Password",
                        weight: FontWeight.bold,
                        size: 24,
                      ),
                      Gap(10),
                      CustomText(
                        text:
                            "For the security & safety please choose a password",
                        weight: FontWeight.w400,
                        size: 14,
                        align: TextAlign.center,
                      ),
                      Gap(30),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          CustomText(text: "Password"),
                          Gap(5),
                          CustomFormFiled(
                            hintText: "Enter your password",
                            isPassword: true,
                          ),
                          Gap(20),
                          CustomText(text: "Confirm password"),
                          Gap(5),
                          CustomFormFiled(
                            hintText: "Confirm your password",
                            isPassword: true,
                          ),
                        ],
                      ),
                      Gap(60),
                      CustomButton(onPressed: () {}, label: "Next"),
                    ],
                  ),
                ),
              );
            },
          ),
        ),
      ),
    );
  }
}
