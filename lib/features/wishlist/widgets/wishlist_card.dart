import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:wishbin/core/constants/app_colors.dart';
import 'package:wishbin/features/wishlist/data/models/wishlist_model.dart';
import 'package:wishbin/shared/custom_text.dart';

class WishlistCard extends StatelessWidget {
  final WishlistModel wishlist;
  final VoidCallback? onTap;

  const WishlistCard({super.key, required this.wishlist, this.onTap});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(12),
      child: Container(
        height: 100,
        padding: const EdgeInsets.all(5),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.08),
              blurRadius: 4,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Row(
          children: [
            // Image
            ClipRRect(
              borderRadius: BorderRadius.circular(12),
              child: Image.asset(
                wishlist.image,
                width: 75,
                height: 75,
                fit: BoxFit.cover,
              ),
            ),

            const Gap(15),

            // Title and Description
            Expanded(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  CustomText(text: wishlist.title, size: 13),

                  const Gap(5),

                  CustomText(
                    text: wishlist.description,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    size: 12,
                    color: Colors.grey.shade700,
                  ),
                ],
              ),
            ),

            const Gap(6),

            // Privacy and Status
            SizedBox(
              width: 50,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Icon(
                    wishlist.isPublic ? Icons.public : Icons.people_alt,
                    size: 15,
                    color: AppColors.primary,
                  ),

                  CustomText(
                    text: wishlist.isActive ? 'Active' : 'Inactive',
                    size: 12,
                    maxLines: 1,
                    color: wishlist.isActive
                        ? const Color(0xff1E7941)
                        : Colors.grey,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
