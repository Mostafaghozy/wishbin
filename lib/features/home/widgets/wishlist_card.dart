import 'package:flutter/material.dart';
import 'package:wishbin/features/home/widgets/wishlist_model.dart';
import 'package:wishbin/shared/custom_text.dart';

class WishlistCard extends StatelessWidget {
  final WishlistModel wishlist;
  final VoidCallback? onTap;

  const WishlistCard({super.key, required this.wishlist, this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 100,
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
