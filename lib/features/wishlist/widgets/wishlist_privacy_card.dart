import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:wishbin/shared/custom_text.dart';

class WishlistPrivacyCard extends StatefulWidget {
  final bool isPublic;
  final ValueChanged<String>? onChanged;

  const WishlistPrivacyCard({
    super.key,
    required this.isPublic,
    this.onChanged,
  });

  @override
  State<WishlistPrivacyCard> createState() => _WishlistPrivacyCardState();
}

class _WishlistPrivacyCardState extends State<WishlistPrivacyCard> {
  late String selectedPrivacy;

  @override
  void initState() {
    super.initState();
    selectedPrivacy = widget.isPublic
        ? 'Anyone with the link can see and shop'
        : 'Friends only';
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 15),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const CustomText(text: 'Accessibility', size: 13),

          const Gap(10),

          Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Row(
              children: [
                const Icon(
                  Icons.lock_person,
                  color: Color(0xff858C5D),
                  size: 23,
                ),

                const Gap(14),

                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const CustomText(text: 'Privacy', size: 13),

                      CustomText(
                        text: selectedPrivacy,
                        size: 11,
                        color: Colors.grey,
                      ),
                    ],
                  ),
                ),

                // PopupMenuButton<String>(
                //   icon: const Icon(Icons.keyboard_arrow_down, size: 22),
                //   onSelected: (value) {
                //     setState(() {
                //       selectedPrivacy = value;
                //     });

                //     widget.onChanged?.call(value);
                //   },
                //   itemBuilder: (context) => const [
                //     PopupMenuItem(
                //       value: 'Anyone with the link can see and shop',
                //       child: Text('Public'),
                //     ),
                //     PopupMenuItem(
                //       value: 'Friends only',
                //       child: Text('Friends only'),
                //     ),
                //   ],
                // ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
