import 'package:flutter/material.dart';
import 'package:wishbin/features/home/data/models/friends_wishlist_model.dart';
import 'package:wishbin/features/home/widgets/friends_wishlist_card.dart';

class FriendsWishlistListView extends StatelessWidget {
  const FriendsWishlistListView({super.key});

  static const List<FriendsWishlistModel> wishlists = [
    FriendsWishlistModel(
      title: 'Birthdays',
      ownerName: 'Abdelrahman Mohamed',
      image: 'assets/home/birthday.jpg',
    ),
    FriendsWishlistModel(
      title: 'Birthdays',
      ownerName: 'Abdelrahman Mohamed',
      image: 'assets/home/birthday.jpg',
    ),
    FriendsWishlistModel(
      title: 'Birthdays',
      ownerName: 'Abdelrahman Mohamed',
      image: 'assets/home/birthday.jpg',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 160,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 12),
        physics: const BouncingScrollPhysics(),
        itemCount: wishlists.length,
        separatorBuilder: (context, index) => const SizedBox(width: 16),
        itemBuilder: (context, index) {
          return FriendsWishlistCard(
            wishlist: wishlists[index],
            onTap: () {
              // Navigate to Friend Wishlist Details
            },
          );
        },
      ),
    );
  }
}
