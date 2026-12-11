import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:wishbin/features/home/widgets/add_wishlist_card.dart';
import 'package:wishbin/features/home/widgets/wishlist_card.dart';
import 'package:wishbin/features/home/widgets/wishlist_model.dart';

class WishlistListView extends StatelessWidget {
  const WishlistListView({super.key});

  static const List<WishlistModel> wishlists = [
    WishlistModel(title: 'Birthdays', image: 'assets/home/birthday.jpg'),
    WishlistModel(title: 'Weddings', image: 'assets/home/wedding.jpg'),
    WishlistModel(title: 'Birthdays', image: 'assets/home/birthday.jpg'),
  ];

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 140,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 10),
        physics: const BouncingScrollPhysics(),
        itemCount: wishlists.length + 1,
        separatorBuilder: (context, index) => const Gap(20),
        itemBuilder: (context, index) {
          if (index == 0) {
            return AddWishlistCard(
              onTap: () {
                // Navigate to Add Wishlist Screen
              },
            );
          }

          final wishlist = wishlists[index - 1];

          return WishlistCard(
            wishlist: wishlist,
            onTap: () {
              // Navigate to Wishlist Details
            },
          );
        },
      ),
    );
  }
}
