import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:wishbin/features/friends/widgets/friend_details_header.dart';
import 'package:wishbin/features/friends/widgets/friend_profile_card.dart';
import 'package:wishbin/features/friends/widgets/friend_wishlist_list.dart';
import 'package:wishbin/features/home/data/models/friend_model.dart';
import 'package:wishbin/shared/custom_text.dart';

class FriendDetailsView extends StatelessWidget {
  final FriendModel friend;

  const FriendDetailsView({super.key, required this.friend});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const FriendDetailsHeader(),
            const Gap(14),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: FriendProfileCard(friend: friend, wishlistCount: 4),
            ),
            const Gap(18),
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 16),
              child: CustomText(text: 'Wishlists', size: 16),
            ),
            const Gap(10),
            const Expanded(child: FriendWishlistList()),
          ],
        ),
      ),
    );
  }
}
