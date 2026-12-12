import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:wishbin/features/wishlist/data/models/product_model.dart';
import 'package:wishbin/shared/custom_text.dart';
import 'product_card.dart';

class ProductsSection extends StatelessWidget {
  const ProductsSection({super.key});

  static const List<ProductModel> products = [
    ProductModel(
      name: 'YSL Libre Product',
      price: '300 AED',
      image: 'assets/perfume.jpg',
    ),
    ProductModel(
      name: 'YSL Libre Product',
      price: '300 AED',
      image: 'assets/perfume.jpg',
    ),
    ProductModel(
      name: 'YSL Libre Product',
      price: '300 AED',
      image: 'assets/perfume.jpg',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Padding(
          padding: EdgeInsets.symmetric(horizontal: 15),
          child: CustomText(text: 'Products', size: 16),
        ),

        const Gap(10),

        SizedBox(
          height: 220,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 15),
            physics: const BouncingScrollPhysics(),
            itemCount: products.length,
            separatorBuilder: (context, index) => const Gap(10),
            itemBuilder: (context, index) {
              return ProductCard(
                product: products[index],
                onViewTap: () {
                  // Open Product Details
                },
              );
            },
          ),
        ),
      ],
    );
  }
}
