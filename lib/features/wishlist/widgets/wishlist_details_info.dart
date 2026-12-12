import 'package:flutter/material.dart';
import 'package:wishbin/features/wishlist/data/models/wishlist_model.dart';
import 'package:wishbin/shared/custom_text.dart';

class WishlistDetailsInfo extends StatelessWidget {
  final WishlistModel wishlist;
  final VoidCallback? onEdit;

  const WishlistDetailsInfo({super.key, required this.wishlist, this.onEdit});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 15),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(child: CustomText(text: wishlist.title, size: 20)),
              IconButton(
                onPressed: onEdit,
                icon: const Icon(Icons.edit_outlined, size: 20),
              ),
            ],
          ),

          CustomText(
            text: wishlist.description,
            size: 14,
            color: Colors.grey.shade600,
          ),
        ],
      ),
    );
  }
}
