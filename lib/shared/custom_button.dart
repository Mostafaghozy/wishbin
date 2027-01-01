import 'package:flutter/material.dart';
import 'package:wishbin/core/constants/app_colors.dart';
import 'package:wishbin/shared/custom_text.dart';

class CustomButton extends StatelessWidget {
  const CustomButton({
    super.key,
    required this.onPressed,
    required this.label,
    this.color,
  });

  final VoidCallback? onPressed;
  final String label;
  final Color? color;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      height: 48,
      child: FilledButton(
        style: FilledButton.styleFrom(
          backgroundColor: AppColors.primary,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
        ),
        onPressed: onPressed,
        child: CustomText(
          text: label,
          color: color,
          size: 16,
          weight: FontWeight.w800,
        ),
      ),
    );
  }
}
