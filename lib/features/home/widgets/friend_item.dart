import 'package:flutter/material.dart';
import 'package:wishbin/core/constants/app_colors.dart';
import 'package:wishbin/features/home/data/models/friend_model.dart';
import 'package:wishbin/shared/custom_ink_well.dart';
import 'package:wishbin/shared/custom_text.dart';

class FriendItem extends StatelessWidget {
  final FriendModel friend;
  final VoidCallback? onTap;

  const FriendItem({super.key, required this.friend, this.onTap});

  @override
  Widget build(BuildContext context) {
    return CustomInkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(12),
      child: SizedBox(
        width: 70,
        child: Column(
          children: [
            Container(
              padding: const EdgeInsets.all(2),
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(color: AppColors.primary, width: 1),
              ),
              child: CircleAvatar(
                radius: 39,
                backgroundColor: AppColors.primary,
                backgroundImage: friend.image != null
                    ? AssetImage(friend.image!)
                    : null,
                child: friend.image == null
                    ? const Icon(
                        Icons.person,
                        size: 50,
                        color: Color(0xffF0F6D9),
                      )
                    : null,
              ),
            ),

            CustomText(
              text: friend.name,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              align: TextAlign.center,
              size: 10,
              weight: FontWeight.w700,
              color: Colors.grey.shade800,
            ),
          ],
        ),
      ),
    );
  }
}
