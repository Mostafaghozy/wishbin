import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:wishbin/core/constants/app_colors.dart';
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
      body: SafeArea(
        child: Form(
          key: _formKey,
          child: ListView(
            padding: const EdgeInsets.fromLTRB(16, 12, 16, 24),
            children: [
              _WishlistImage(),
              const Gap(20),
              const CustomText(text: 'Wishlist Name', size: 13),
              const Gap(8),
              TextFormField(
                controller: _nameController,
                textInputAction: TextInputAction.next,
                decoration: _inputDecoration('Enter your wishlist name'),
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
                    _isPublic =
                        value == 'Anyone with the link can see and shop';
                  });
                },
              ),
              const Gap(16),
              const CustomText(text: 'Description', size: 13),
              const Gap(8),
              TextFormField(
                controller: _descriptionController,
                minLines: 3,
                maxLines: 5,
                textInputAction: TextInputAction.done,
                decoration: _inputDecoration(
                  'Enter your wishlist description',
                ),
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
      ),
    );
  }

  InputDecoration _inputDecoration(String hintText) {
    return InputDecoration(
      hintText: hintText,
      hintStyle: const TextStyle(
        color: Color(0xff9E9E9E),
        fontSize: 13,
        fontFamily: 'Urbanist',
      ),
      filled: true,
      fillColor: Colors.white,
      contentPadding: const EdgeInsets.symmetric(
        horizontal: 16,
        vertical: 14,
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: BorderSide(color: Colors.grey.shade300),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(color: AppColors.primary),
      ),
      errorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(color: Colors.red),
      ),
      focusedErrorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(color: Colors.red),
      ),
    );
  }
}

class _WishlistImage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return AspectRatio(
      aspectRatio: 16 / 9,
      child: Stack(
        fit: StackFit.expand,
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(16),
            child: Image.asset(
              'assets/home/birthday.jpg',
              fit: BoxFit.cover,
            ),
          ),
          Positioned(
            right: 12,
            bottom: 12,
            child: Material(
              color: Colors.white,
              shape: const CircleBorder(),
              child: IconButton(
                onPressed: () {
                  // Select a wishlist image.
                },
                icon: const Icon(Icons.edit_outlined, size: 20),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
