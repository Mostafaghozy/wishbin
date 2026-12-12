import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:wishbin/features/wishlist/data/models/wishlist_model.dart';
import 'package:wishbin/features/wishlist/views/wishlist_details_view.dart';
import 'package:wishbin/features/wishlist/widgets/wishlist_card.dart';

class WishlistListView extends StatelessWidget {
  const WishlistListView({super.key});

  static const List<WishlistModel> wishlists = [
    WishlistModel(
      title: 'Birthdays',
      description: 'Lorem ipsum eros varius non sit sit mi duis aliquet',
      image: 'assets/home/birthday.jpg',
      isPublic: true,
      isActive: false,
    ),
    WishlistModel(
      title: 'Birthdays',
      description: 'Lorem ipsum eros varius non sit sit mi duis aliquet',
      image: 'assets/home/birthday.jpg',
      isPublic: false,
      isActive: true,
    ),
    WishlistModel(
      title: 'Birthdays',
      description: 'Lorem ipsum eros varius non sit sit mi duis aliquet',
      image: 'assets/home/birthday.jpg',
      isPublic: true,
      isActive: true,
    ),
    WishlistModel(
      title: 'Birthdays',
      description: 'Lorem ipsum eros varius non sit sit mi duis aliquet',
      image: 'assets/home/birthday.jpg',
      isPublic: true,
      isActive: true,
    ),
    WishlistModel(
      title: 'Birthdays',
      description: 'Lorem ipsum eros varius non sit sit mi duis aliquet',
      image: 'assets/home/birthday.jpg',
      isPublic: true,
      isActive: true,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return ListView.separated(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      itemCount: wishlists.length,
      physics: const BouncingScrollPhysics(),

      separatorBuilder: (context, index) => const Gap(10),

      itemBuilder: (context, index) {
        final wishlist = wishlists[index];

        return WishlistCard(
          wishlist: wishlist,
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) {
                  return WishlistDetailsView(wishlist: wishlist);
                },
              ),
            );
          },
        );
      },
    );
  }
}
