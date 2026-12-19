import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:wishbin/features/home/data/models/friends_wishlist_model.dart';
import 'package:wishbin/shared/custom_ink_well.dart';
import 'package:wishbin/shared/custom_text.dart';

class FriendsWishlistCard extends StatelessWidget {
  final FriendsWishlistModel wishlist;
  final VoidCallback? onTap;

  const FriendsWishlistCard({super.key, required this.wishlist, this.onTap});

  @override
  Widget build(BuildContext context) {
    return CustomInkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(12),
      child: Container(
        width: 155,
        height: 140,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
        ),
        clipBehavior: Clip.antiAlias,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Wishlist Image
            Image.asset(
              wishlist.image,
              height: 95,
              width: double.infinity,
              fit: BoxFit.cover,
            ),

            // Wishlist Details
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 10),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  CustomText(
                    text: wishlist.title,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    size: 12,
                    weight: FontWeight.w700,
                    color: Color(0xff252525),
                  ),

                  const Gap(2),

                  CustomText(
                    text: wishlist.ownerName,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    size: 10,
                    color: Colors.grey.shade700,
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
