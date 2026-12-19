import 'package:flutter/material.dart';
import 'package:wishbin/shared/custom_ink_well.dart';
import 'package:wishbin/shared/custom_text.dart';

class WishlistHeader extends StatelessWidget {
  final VoidCallback? onViewAllTap;

  const WishlistHeader({super.key, this.onViewAllTap});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 10),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          const CustomText(text: "My Wishlists", size: 16),

          CustomInkWell(
            onTap: onViewAllTap,
            borderRadius: BorderRadius.circular(8),
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 6),
            child: CustomText(
              text: 'View all',
              size: 12,
              weight: FontWeight.w600,
              color: Colors.grey.shade800,
            ),
          ),
        ],
      ),
    );
  }
}
