import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:wishbin/features/home/data/models/friend_model.dart';
import 'package:wishbin/shared/custom_text.dart';

class FriendCard extends StatelessWidget {
  final FriendModel friend;
  final int wishlistCount;
  final VoidCallback? onTap;

  const FriendCard({
    super.key,
    required this.friend,
    required this.wishlistCount,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(12),
      child: Container(
        height: 64,
        padding: const EdgeInsets.symmetric(horizontal: 12),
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
            CircleAvatar(
              radius: 22,
              backgroundImage: friend.image != null
                  ? AssetImage(friend.image!)
                  : null,
              child: friend.image == null
                  ? const Icon(Icons.person, color: Colors.grey)
                  : null,
            ),
            const Gap(12),
            Expanded(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  CustomText(text: friend.name, size: 14),
                  const Gap(2),
                  CustomText(
                    text: '$wishlistCount wishlists',
                    size: 12,
                    color: Colors.grey.shade700,
                  ),
                ],
              ),
            ),
            const Icon(Icons.chevron_right_rounded, size: 22),
          ],
        ),
      ),
    );
  }
}
