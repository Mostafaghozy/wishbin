import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:wishbin/core/constants/app_colors.dart';
import 'package:wishbin/shared/custom_ink_well.dart';
import 'package:wishbin/shared/custom_text.dart';

class AddWishlistHomeCard extends StatelessWidget {
  final VoidCallback? onTap;

  const AddWishlistHomeCard({super.key, this.onTap});

  @override
  Widget build(BuildContext context) {
    return CustomInkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(12),
      child: Container(
        width: 120,
        height: 120,
        decoration: BoxDecoration(
          color: const Color(0xffEEF9C7),
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: AppColors.primary, width: 1),
        ),
        child: const Column(
          mainAxisAlignment: MainAxisAlignment.center,

          children: [
            Icon(Icons.add, size: 50, color: AppColors.primary),
            Gap(10),
            CustomText(
              text: 'Add Wishlist',
              size: 12,
              color: AppColors.primary,
              weight: FontWeight.w600,
            ),
          ],
        ),
      ),
    );
  }
}
