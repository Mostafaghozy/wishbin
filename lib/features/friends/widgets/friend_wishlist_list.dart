import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:wishbin/features/friends/widgets/friend_wishlist_card.dart';
import 'package:wishbin/features/wishlist/data/models/wishlist_model.dart';

class FriendWishlistList extends StatelessWidget {
  const FriendWishlistList({super.key});

  static const List<WishlistModel> wishlists = [
    WishlistModel(
      title: 'Birthdays',
      description: 'Lorem ipsum dolor sit amet, consectetur adipiscing elit.',
      image: 'assets/home/birthday.jpg',
      isPublic: true,
      isActive: true,
    ),
    WishlistModel(
      title: 'Birthdays',
      description: 'Lorem ipsum dolor sit amet, consectetur adipiscing elit.',
      image: 'assets/home/birthday.jpg',
      isPublic: true,
      isActive: true,
    ),
    WishlistModel(
      title: 'Birthdays',
      description: 'Lorem ipsum dolor sit amet, consectetur adipiscing elit.',
      image: 'assets/home/birthday.jpg',
      isPublic: true,
      isActive: true,
    ),
    WishlistModel(
      title: 'Birthdays',
      description: 'Lorem ipsum dolor sit amet, consectetur adipiscing elit.',
      image: 'assets/home/birthday.jpg',
      isPublic: true,
      isActive: true,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return ListView.separated(
      padding: const EdgeInsets.fromLTRB(16, 0, 16, 20),
      itemCount: wishlists.length,
      separatorBuilder: (_, _) => const Gap(10),
      itemBuilder: (_, index) {
        return FriendWishlistCard(wishlist: wishlists[index]);
      },
    );
  }
}
