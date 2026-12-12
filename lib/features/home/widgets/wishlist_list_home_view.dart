import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:wishbin/features/home/data/models/wishlist_home_model.dart';
import 'package:wishbin/features/home/widgets/add_wishlist_home_card.dart';
import 'package:wishbin/features/home/widgets/wishlist_home_card.dart';

class WishlistListHomeView extends StatelessWidget {
  const WishlistListHomeView({super.key});

  static const List<WishlistHomeModel> wishlists = [
    WishlistHomeModel(title: 'Birthdays', image: 'assets/home/birthday.jpg'),
    WishlistHomeModel(title: 'Weddings', image: 'assets/home/wedding.jpg'),
    WishlistHomeModel(title: 'Birthdays', image: 'assets/home/birthday.jpg'),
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
            return AddWishlistHomeCard(
              onTap: () {
                // Navigate to Add Wishlist Screen
              },
            );
          }

          final wishlist = wishlists[index - 1];

          return WishlistHomeCard(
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
