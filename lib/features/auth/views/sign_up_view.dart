import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:wishbin/core/constants/app_colors.dart';
import 'package:wishbin/features/auth/widgets/custom_form_filed.dart';
import 'package:wishbin/shared/custom_app_bar.dart';
import 'package:wishbin/shared/custom_button.dart';
import 'package:wishbin/shared/custom_text.dart';

class SignUpView extends StatelessWidget {
  const SignUpView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: PreferredSize(
        preferredSize: const Size.fromHeight(kToolbarHeight),
        child: CustomAppBar(),
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.only(top: 50, right: 10, left: 10),
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                CustomText(
                  text: "Start with Wishbin",
                  weight: FontWeight.bold,
                  size: 24,
                ),
                Gap(10),
                CustomText(
                  text: "Discover products, that match your need",
                  weight: FontWeight.w400,
                  size: 14,
                ),
                Gap(30),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        CustomText(text: "First Name"),
                        Gap(5),
                        CustomFormFiled(
                          hintText: "First name",
                          isPassword: false,
                          width: 170,
                        ),
                      ],
                    ),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        CustomText(text: "Last name"),
                        Gap(5),
                        CustomFormFiled(
                          hintText: "Last name",
                          isPassword: false,
                          width: 170,
                        ),
                      ],
                    ),
                  ],
                ),
                Gap(30),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    CustomText(text: "Email Address"),
                    Gap(5),
                    CustomFormFiled(
                      hintText: "Enter your email address",
                      isPassword: false,
                    ),
                    Gap(20),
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
                CustomButton(onPressed: () {}, label: "Signup"),
                Gap(60),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,

                  children: [
                    CustomText(text: "You have Account?", size: 12),
                    TextButton(
                      style: TextButton.styleFrom(
                        padding: EdgeInsets.zero,
                        minimumSize: Size.zero,
                        tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                      ),
                      onPressed: () {},
                      child: CustomText(
                        text: " Sign in",
                        color: AppColors.primary,
                        size: 12,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
