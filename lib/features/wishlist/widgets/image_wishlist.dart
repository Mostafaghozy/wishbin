import 'package:flutter/material.dart';
import 'package:wishbin/shared/custom_ink_well.dart';

class WishlistImage extends StatelessWidget {
  const WishlistImage({super.key});

  @override
  Widget build(BuildContext context) {
    return AspectRatio(
      aspectRatio: 16 / 9,
      child: Stack(
        fit: StackFit.expand,
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(12),
            child: Image.asset('assets/home/birthday.jpg', fit: BoxFit.cover),
          ),
          Positioned(
            right: 12,
            bottom: 12,
            child: CustomInkWell(
              onTap: () {},
              borderRadius: BorderRadius.circular(20),
              child: CircleAvatar(
                radius: 20,
                backgroundColor: Colors.white,

                child: const Icon(Icons.edit_outlined, size: 20),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
