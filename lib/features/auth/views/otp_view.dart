import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:wishbin/core/constants/app_colors.dart';
import 'package:wishbin/features/auth/widgets/otp_widget.dart';
import 'package:wishbin/features/auth/widgets/resend_otp_widget.dart';
import 'package:wishbin/shared/custom_app_bar.dart';
import 'package:wishbin/shared/custom_button.dart';
import 'package:wishbin/shared/custom_ink_well.dart';
import 'package:wishbin/shared/custom_text.dart';

class OtpView extends StatelessWidget {
  const OtpView({super.key});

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
          child: CustomInkWell(
            onTap: () => FocusScope.of(context).unfocus(),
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
                          text: "Enter Verification Code",
                          weight: FontWeight.bold,
                          size: 24,
                        ),
                        Gap(10),
                        CustomText(
                          text: "We have sent Code to",
                          weight: FontWeight.w400,
                          size: 14,
                        ),
                        Gap(10),
                        CustomText(
                          text: "Abdosfwt66@gmail.com",
                          weight: FontWeight.w600,
                          size: 14,
                        ),
                        Gap(30),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            CustomText(text: "Enter the 6-digit code"),
                            Gap(5),
                            OtpWidget(
                              length: 6,
                              onCompleted: (otp) {
                                print("OTP Code: $otp");
                              },
                            ),
                            Gap(15),
                            ResendOtpWidget(),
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
      ),
    );
  }
}
