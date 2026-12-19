import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:wishbin/core/constants/app_colors.dart';
import 'package:wishbin/features/auth/views/reset_password_view.dart';
import 'package:wishbin/features/auth/widgets/custom_form_filed.dart';
import 'package:wishbin/features/profile/widgets/profile_subpage_scaffold.dart';
import 'package:wishbin/shared/custom_button.dart';
import 'package:wishbin/shared/custom_ink_well.dart';
import 'package:wishbin/shared/custom_text.dart';

class ChangePasswordView extends StatelessWidget {
  const ChangePasswordView({super.key});

  @override
  Widget build(BuildContext context) {
    return ProfileSubpageScaffold(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 10),
        child: CustomInkWell(
          onTap: () => FocusScope.of(context).unfocus(),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              CircleAvatar(
                backgroundColor: AppColors.primary,
                radius: 70,
                child: CustomText(text: "Logo", color: Colors.white, size: 20),
              ),
              Gap(20),
              CustomText(
                text: "Change Your Password",
                weight: FontWeight.bold,
                size: 24,
              ),
              Gap(10),
              CustomText(
                text: "We need to verify you. We will send you a one time",
                weight: FontWeight.w400,
                size: 14,
                align: TextAlign.center,
              ),
              Gap(30),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  CustomText(text: "Old Password"),
                  Gap(5),
                  CustomFormFiled(
                    hintText: "Enter your old password",
                    isPassword: true,
                  ),
                  Gap(20),
                  CustomText(text: "New Password"),
                  Gap(5),
                  CustomFormFiled(
                    hintText: "Enter your new password",
                    isPassword: true,
                  ),
                  Gap(20),
                  CustomText(text: "Confirm New password"),
                  Gap(5),
                  CustomFormFiled(
                    hintText: "Confirm your new password",
                    isPassword: true,
                  ),
                ],
              ),
              Gap(60),
              CustomButton(
                onPressed: () {
                  //go to password reset successful
                },
                label: "Change Password",
              ),
              Gap(70),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  CustomText(text: "You forget password?", size: 12),
                  TextButton(
                    style: TextButton.styleFrom(
                      padding: EdgeInsets.zero,
                      minimumSize: Size.zero,
                      tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                    ),
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const ResetPasswordView(),
                        ),
                      );
                    },
                    child: CustomText(
                      text: " Reset Password",
                      color: AppColors.primary,
                      size: 12,
                    ),
                  ),
                ],
              ),
              Gap(50),
            ],
          ),
        ),
      ),
    );
  }
}
