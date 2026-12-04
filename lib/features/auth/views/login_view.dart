import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:wishbin/core/constants/app_colors.dart';
import 'package:wishbin/features/auth/views/sign_up_view.dart';
import 'package:wishbin/features/auth/widgets/custom_form_filed.dart';
import 'package:wishbin/features/auth/widgets/remember_me_row.dart';
import 'package:wishbin/shared/custom_button.dart';
import 'package:wishbin/shared/custom_text.dart';

class LoginView extends StatelessWidget {
  const LoginView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.only(top: 80, left: 10, right: 10),
        child: Center(
          child: LayoutBuilder(
            builder: (context, constraints) {
              return SingleChildScrollView(
                child: ConstrainedBox(
                  constraints:
                      BoxConstraints(minHeight: constraints.maxHeight),
                  child: GestureDetector(
                    onTap: () => FocusScope.of(context).unfocus(),
                    behavior: HitTestBehavior.translucent,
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
                          text: "Welcome to Wishbin",
                          weight: FontWeight.bold,
                          size: 24,
                        ),
                        Gap(10),
                        CustomText(
                          text:
                              "enjoy a shopping experience made just for you.",
                          weight: FontWeight.w400,
                          size: 14,
                        ),
                        Gap(30),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            CustomText(text: "Email or Username"),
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
                            Gap(15),
                            RememberMeRow(),
                          ],
                        ),
                        Gap(70),
                        CustomButton(onPressed: () {}, label: "Login"),
                        Gap(70),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            CustomText(text: "New to Wishbin?", size: 12),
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
                                    builder: (context) => const SignUpView(),
                                  ),
                                );
                              },
                              child: CustomText(
                                text: " Create an account",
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
              );
            },
          ),
        ),
      ),
    );
  }
}
