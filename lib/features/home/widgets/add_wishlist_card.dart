import 'package:flutter/material.dart';
import 'package:wishbin/core/constants/app_colors.dart';
import 'package:wishbin/shared/custom_text.dart';

class AddWishlistCard extends StatelessWidget {
  final VoidCallback? onTap;

  const AddWishlistCard({super.key, this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 100,
        height: 120,
        decoration: BoxDecoration(
          color: const Color(0xffEEF9C7),
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: AppColors.primary, width: 1),
        ),
        child: const Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.add, size: 40, color: Color(0xff858C5D)),
            SizedBox(height: 22),
            CustomText(
              text: 'Add Wishlist',
              size: 12,
              color: Color(0xff858C5D),
              weight: FontWeight.w500,
            ),
          ],
        ),
      ),
    );
  }
}
