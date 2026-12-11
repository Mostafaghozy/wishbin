import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:wishbin/features/home/views/friends_list_view.dart';
import 'package:wishbin/features/home/views/friends_wishlist_list_view.dart';
import 'package:wishbin/features/home/views/wishlist_list_view.dart';
import 'package:wishbin/features/home/widgets/app_bar_home.dart';
import 'package:wishbin/features/home/widgets/banner_widget.dart';
import 'package:wishbin/features/home/widgets/friends_header.dart';
import 'package:wishbin/features/home/widgets/friends_wishlist_header.dart';
import 'package:wishbin/features/home/widgets/wishlist_header.dart';
import 'package:wishbin/shared/custom_text.dart';

class HomeView extends StatelessWidget {
  const HomeView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const AppBarHome(),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 8),
        child: LayoutBuilder(
          builder: (context, constraints) {
            return SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const BannerWidget(
                    image: "assets/home/banner.png",
                    txt: "Your Wishlist Brought to Life",
                    desc: "find everything you love in one place.",
                  ),
                  Gap(20),
                  WishlistHeader(
                    onViewAllTap: () {
                      // Navigate to All Wishlists Screen
                    },
                  ),
                  Gap(16),
                  const WishlistListView(),
                  Gap(20),
                  FriendsHeader(
                    onViewAllTap: () {
                      // Navigate to Friends Screen
                    },
                  ),

                  const Gap(16),

                  const FriendsListView(),
                  Gap(20),
                  FriendsWishlistHeader(
                    onViewAllTap: () {
                      // Navigate to All Friends Wishlists
                    },
                  ),
                  const Gap(16),

                  const FriendsWishlistListView(),
                  Gap(50),
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}
