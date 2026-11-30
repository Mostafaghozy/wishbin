import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:wishbin/core/constants/app_colors.dart';
import 'package:wishbin/shared/custom_text.dart';

class RememberMeRow extends StatefulWidget {
  const RememberMeRow({super.key});

  @override
  State<RememberMeRow> createState() => _RememberMeRowState();
}

class _RememberMeRowState extends State<RememberMeRow> {
  bool rememberMe = true;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        // Remember Me Checkbox
        SizedBox(
          width: 15,
          height: 15,
          child: Checkbox(
            value: rememberMe,
            onChanged: (value) {
              setState(() {
                rememberMe = value ?? false;
              });
            },
            activeColor: AppColors.primary,
            checkColor: Colors.white,
            side: const BorderSide(color: AppColors.primary),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(2),
            ),
            materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
          ),
        ),

        Gap(10),

        const CustomText(text: 'Remember Me'),

        const Spacer(),

        // Forgot Password
        TextButton(
          onPressed: () {
            // Navigate to Forgot Password Screen
          },
          style: TextButton.styleFrom(
            padding: EdgeInsets.zero,
            minimumSize: Size.zero,
            tapTargetSize: MaterialTapTargetSize.shrinkWrap,
          ),
          child: const CustomText(text: 'Forgot Password', color: Colors.black),
        ),
      ],
    );
  }
}
