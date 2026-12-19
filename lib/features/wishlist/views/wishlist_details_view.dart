import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:wishbin/features/wishlist/data/models/wishlist_model.dart';
import 'package:wishbin/features/wishlist/widgets/add_product_section.dart';
import 'package:wishbin/features/wishlist/widgets/products_section.dart';
import '../widgets/wishlist_details_header.dart';
import '../widgets/wishlist_details_info.dart';
import '../widgets/wishlist_privacy_card.dart';

class WishlistDetailsView extends StatelessWidget {
  final WishlistModel wishlist;

  const WishlistDetailsView({super.key, required this.wishlist});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Image and Actions
            WishlistDetailsHeader(
              wishlist: wishlist,
              onShare: () {
                // Share wishlist
              },
              onDelete: () {
                // Delete wishlist
              },
              onEdit: () {
                // Edit wishlist image
              },
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 15),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
              const Gap(10),

              // Wishlist Information
              WishlistDetailsInfo(
                wishlist: wishlist,
                onEdit: () {
                  // Edit wishlist information
                },
              ),

              const Gap(20),

              // Accessibility
              WishlistPrivacyCard(
                isPublic: wishlist.isPublic,
                onChanged: (value) {
                  // Update wishlist privacy
                },
              ),

              const Gap(20),
              const ProductsSection(),
              const Gap(20),
              AddProductSection(
                onAddProduct: (link) {
                  debugPrint('Product Link: $link');

                  // Later:
                  // Validate URL
                  // Call AddProductUseCase
                  // Update products list
                },
              ),
              const Gap(50),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
