import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:wishbin/core/constants/app_colors.dart';
import 'package:wishbin/features/auth/widgets/custom_form_filed.dart';
import 'package:wishbin/features/wishlist/widgets/image_wishlist.dart';
import 'package:wishbin/features/wishlist/widgets/wishlist_privacy_card.dart';
import 'package:wishbin/shared/custom_text.dart';

class AddWishlistView extends StatefulWidget {
  const AddWishlistView({super.key});

  @override
  State<AddWishlistView> createState() => _AddWishlistViewState();
}

class _AddWishlistViewState extends State<AddWishlistView> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _descriptionController = TextEditingController();

  bool _isPublic = true;

  @override
  void dispose() {
    _nameController.dispose();
    _descriptionController.dispose();
    super.dispose();
  }

  void _createWishlist() {
    if (!_formKey.currentState!.validate()) {
      return;
    }

    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          onPressed: () => Navigator.pop(context),
          icon: const Icon(Icons.undo_rounded),
        ),
        title: const CustomText(text: 'Add Wishlist', size: 16),
        centerTitle: true,
      ),
      body: Form(
        key: _formKey,
        child: ListView(
          padding: const EdgeInsets.fromLTRB(16, 12, 16, 24),
          children: [
            WishlistImage(),
            const Gap(20),
            const CustomText(text: 'Wishlist Name'),
            const Gap(8),
            CustomFormFiled(
              hintText: 'Enter your wishlist name',
              isPassword: false,
              controller: _nameController,
              textInputAction: TextInputAction.next,
              height: 72,
              validator: (value) {
                if (value == null || value.trim().isEmpty) {
                  return 'Please enter a wishlist name';
                }
                return null;
              },
            ),
            const Gap(16),
            WishlistPrivacyCard(
              isPublic: _isPublic,
              onChanged: (value) {
                setState(() {
                  _isPublic = value == 'Anyone with the link can see and shop';
                });
              },
            ),
            const Gap(16),
            const CustomText(text: 'Description'),
            const Gap(8),
            CustomFormFiled(
              hintText: 'Enter your wishlist description',
              isPassword: false,
              controller: _descriptionController,
              minLines: 10,
              maxLines: 10,
              padding: EdgeInsets.symmetric(horizontal: 15, vertical: 10),
              height: 90,
              textInputAction: TextInputAction.done,
            ),
            const Gap(28),
            SizedBox(
              height: 48,
              child: FilledButton(
                onPressed: _createWishlist,
                style: FilledButton.styleFrom(
                  backgroundColor: AppColors.primary,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                child: const CustomText(
                  text: 'Create Wishlist',
                  size: 14,
                  color: Colors.white,
                  weight: FontWeight.w700,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
