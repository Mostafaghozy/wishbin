import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:wishbin/core/constants/app_colors.dart';
import 'package:wishbin/shared/custom_text.dart';

class AddProductSection extends StatefulWidget {
  final ValueChanged<String>? onAddProduct;

  const AddProductSection({super.key, this.onAddProduct});

  @override
  State<AddProductSection> createState() => _AddProductSectionState();
}

class _AddProductSectionState extends State<AddProductSection> {
  final TextEditingController controller = TextEditingController();

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  void addProduct() {
    final link = controller.text.trim();

    if (link.isEmpty) return;

    widget.onAddProduct?.call(link);
    controller.clear();
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 18),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const CustomText(text: 'Add Product', size: 16),

          const Gap(10),

          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(15),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(12),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.20),
                  blurRadius: 5,
                  offset: const Offset(0, 2),
                ),
              ],
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const CustomText(text: 'Save Anything You Love!', size: 16),

                const Gap(7),

                CustomText(
                  text:
                      'Add products from any online store and keep all your favorite finds in one place.',
                  size: 12,
                  color: Colors.grey.shade800,
                ),

                const Gap(16),

                TextField(
                  controller: controller,
                  keyboardType: TextInputType.url,
                  textInputAction: TextInputAction.done,
                  onSubmitted: (_) => addProduct(),
                  decoration: InputDecoration(
                    hintText: 'Paste product link',
                    hintStyle: TextStyle(
                      fontSize: 12,
                      color: Colors.grey.shade700,
                      fontWeight: FontWeight.w700,
                      fontFamily: "Urbanist",
                    ),
                    prefixIcon: const Icon(
                      Icons.link,
                      size: 20,
                      color: AppColors.primary,
                    ),
                    suffixIcon: IconButton(
                      onPressed: addProduct,
                      icon: const Icon(
                        Icons.arrow_forward,
                        size: 18,
                        color: AppColors.primary,
                      ),
                    ),
                    contentPadding: const EdgeInsets.symmetric(vertical: 8),

                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: BorderSide(
                        color: AppColors.primary,
                        width: 1.5,
                      ),
                    ),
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
