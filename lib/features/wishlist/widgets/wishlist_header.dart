import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:wishbin/shared/custom_text.dart';

class WishlistHeader extends StatelessWidget {
  final int wishlistCount;
  final VoidCallback? onAddTap;

  const WishlistHeader({super.key, required this.wishlistCount, this.onAddTap});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 8),
      child: Row(
        children: [
          const CustomText(text: 'Wishlists', size: 16),

          const Gap(80),

          CustomText(
            text: '$wishlistCount wishlists',
            size: 12,
            color: Colors.grey.shade700,
          ),

          const Spacer(),

          InkWell(
            onTap: onAddTap,
            borderRadius: BorderRadius.circular(50),
            child: const CircleAvatar(
              radius: 14,
              backgroundColor: Colors.white,
              child: Icon(Icons.add, size: 21, color: Colors.black),
            ),
          ),
        ],
      ),
    );
  }
}
