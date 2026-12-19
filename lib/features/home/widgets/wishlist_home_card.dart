import 'package:flutter/material.dart';
import 'package:wishbin/features/home/data/models/wishlist_home_model.dart';
import 'package:wishbin/shared/custom_ink_well.dart';
import 'package:wishbin/shared/custom_text.dart';

class WishlistHomeCard extends StatelessWidget {
  final WishlistHomeModel wishlist;
  final VoidCallback? onTap;

  const WishlistHomeCard({super.key, required this.wishlist, this.onTap});

  @override
  Widget build(BuildContext context) {
    return CustomInkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(12),
      child: Container(
        width: 120,
        height: 120,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(12),
          image: DecorationImage(
            image: AssetImage(wishlist.image),
            fit: BoxFit.cover,
          ),
        ),
        child: Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(12),
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [
                Colors.transparent,
                Colors.black.withValues(alpha: 0.80),
              ],
            ),
          ),
          alignment: Alignment.bottomCenter,
          padding: const EdgeInsets.only(bottom: 6),
          child: CustomText(
            text: wishlist.title,
            color: Colors.white,
            size: 12,
            weight: FontWeight.bold,
          ),
        ),
      ),
    );
  }
}
