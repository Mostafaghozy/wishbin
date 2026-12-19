import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:wishbin/features/wishlist/widgets/add_product_header.dart';
import 'package:wishbin/features/wishlist/widgets/add_product_form.dart';

class AddProductView extends StatelessWidget {
  const AddProductView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const AddProductHeader(),
            const Gap(18),
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.fromLTRB(16, 0, 16, 24),
                child: const AddProductForm(),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
