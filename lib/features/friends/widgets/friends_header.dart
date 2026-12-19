import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:wishbin/shared/custom_ink_well.dart';
import 'package:wishbin/shared/custom_text.dart';

class FriendsHeader extends StatelessWidget {
  final int friendCount;
  final VoidCallback? onProfileTap;

  const FriendsHeader({
    super.key,
    required this.friendCount,
    this.onProfileTap,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 12, 16, 0),
      child: Row(
        children: [
          const CustomText(text: 'Friends', size: 18, weight: FontWeight.w700),
          const Spacer(),
          CustomText(
            text: '$friendCount mutual friends',
            size: 12,
            color: Colors.grey.shade700,
          ),
          const Spacer(),
          CustomInkWell(
            onTap: () => onProfileTap,
            borderRadius: BorderRadius.circular(20),
            child: CircleAvatar(
              radius: 20,

              backgroundColor: Colors.white,
              child: const Icon(
                CupertinoIcons.person_add,
                color: Colors.black,
                size: 25,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
