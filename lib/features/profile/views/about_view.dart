import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:wishbin/core/constants/app_colors.dart';
import 'package:wishbin/shared/custom_text.dart';
import '../widgets/profile_subpage_scaffold.dart';

class AboutView extends StatelessWidget {
  const AboutView({super.key});

  @override
  Widget build(BuildContext context) {
    return ProfileSubpageScaffold(
      title: const CustomText(text: "About Wishbin"),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          const CircleAvatar(
            backgroundColor: AppColors.primary,
            radius: 70,
            child: CustomText(text: "Logo", color: Colors.white, size: 20),
          ),
          const Gap(20),
          const CustomText(text: "Wishbin", weight: FontWeight.bold, size: 24),
          const Gap(10),
          const SizedBox(
            width: double.infinity,
            child: CustomText(
              text:
                  "Lorem ipsum eros varius non sit sit mi duis aliquet ornare "
                  "viverra nisi in aliquet urna lorem sit liber Lorem ipsum eros "
                  "varius non sit sit mi duis aliquet ornare viverra nisi in "
                  "aliquet urna lorem sit libero Lorem ipsum eros varius non "
                  "sit sit mi duis aliquet ornare viverra nisi in aliquet urna "
                  "lorem sit liber Lorem ipsum eros varius non sit sit mi duis "
                  "aliquet ornare viverra nisi in aliquet urna lorem sit libero "
                  "Lorem ipsum eros varius non sit sit mi duis aliquet ornare "
                  "viverra nisi in aliquet urna lorem sit liber Lorem ipsum eros "
                  "varius non sit sit mi duis aliquet ornare viverra nisi in "
                  "aliquet urna lorem sit libero",
              weight: FontWeight.w600,
              size: 14,
              align: TextAlign.center,
            ),
          ),
        ],
      ),
    );
  }
}
