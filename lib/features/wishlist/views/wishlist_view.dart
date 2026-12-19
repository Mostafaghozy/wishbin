import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:wishbin/features/wishlist/views/add_wishlist_view.dart';
import 'package:wishbin/features/wishlist/widgets/wishlist_list_view.dart';
import '../widgets/wishlist_header.dart';

class WishlistView extends StatelessWidget {
  const WishlistView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.only(top: 12, left: 8, right: 8),
          child: Column(
            children: [
              WishlistHeader(
                wishlistCount: 5,
                onAddTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => const AddWishlistView(),
                    ),
                  );
                },
              ),

              const Gap(18),

              const Expanded(child: WishlistListView()),
            ],
          ),
        ),
      ),
    );
  }
}
