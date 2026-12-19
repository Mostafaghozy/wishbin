import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:wishbin/features/wishlist/data/models/wishlist_model.dart';
import 'package:wishbin/shared/custom_text.dart';

class FriendWishlistCard extends StatelessWidget {
  final WishlistModel wishlist;
  final VoidCallback? onTap;

  const FriendWishlistCard({super.key, required this.wishlist, this.onTap});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(12),
      child: Container(
        height: 88,
        padding: const EdgeInsets.all(8),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.06),
              blurRadius: 5,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Row(
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(9),
              child: Image.asset(
                wishlist.image,
                width: 72,
                height: 72,
                fit: BoxFit.cover,
              ),
            ),
            const Gap(12),
            Expanded(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  CustomText(text: wishlist.title, size: 14),
                  const Gap(4),
                  CustomText(
                    text: wishlist.description,
                    size: 12,
                    color: Colors.grey.shade700,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                ],
              ),
            ),
            const Gap(8),
            const Icon(Icons.public_outlined, size: 18),
          ],
        ),
      ),
    );
  }
}
