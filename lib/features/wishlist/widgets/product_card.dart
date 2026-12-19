import 'package:flutter/material.dart';
import 'package:wishbin/shared/custom_ink_well.dart';
import 'package:gap/gap.dart';
import 'package:wishbin/features/wishlist/data/models/product_model.dart';
import 'package:wishbin/shared/custom_text.dart';

class ProductCard extends StatefulWidget {
  final ProductModel product;
  final VoidCallback? onViewTap;

  const ProductCard({super.key, required this.product, this.onViewTap});

  @override
  State<ProductCard> createState() => _ProductCardState();
}

class _ProductCardState extends State<ProductCard> {
  late bool isFavorite;

  @override
  void initState() {
    super.initState();
    isFavorite = widget.product.isFavorite;
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 170,
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(color: Colors.black.withValues(alpha: 0.10), blurRadius: 4),
        ],

        borderRadius: BorderRadius.circular(12),
      ),
      clipBehavior: Clip.antiAlias,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Product Image
          SizedBox(
            height: 112,
            width: double.infinity,
            child: Stack(
              fit: StackFit.expand,
              children: [
                Image.asset(widget.product.image, fit: BoxFit.cover),

                Positioned(
                  top: 10,
                  right: 10,
                  child: CustomInkWell(
                    onTap: () {
                      setState(() {
                        isFavorite = !isFavorite;
                      });
                    },
                    borderRadius: BorderRadius.circular(20),
                    child: Icon(
                      isFavorite ? Icons.favorite : Icons.favorite_border,
                      color: Colors.white,
                      size: 20,
                    ),
                  ),
                ),
              ],
            ),
          ),

          // Product Information
          Padding(
            padding: const EdgeInsets.fromLTRB(11, 9, 11, 10),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                CustomText(
                  text: widget.product.name,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  size: 12,
                  color: Colors.grey.shade800,
                ),

                const Gap(5),

                CustomText(text: widget.product.price, size: 12),

                const Gap(13),

                SizedBox(
                  width: double.infinity,
                  height: 26,
                  child: ElevatedButton(
                    onPressed: widget.onViewTap,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xff858C5D),
                      foregroundColor: Colors.white,
                      elevation: 0,
                      padding: EdgeInsets.zero,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(20),
                      ),
                    ),
                    child: CustomText(text: 'View', size: 12),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
