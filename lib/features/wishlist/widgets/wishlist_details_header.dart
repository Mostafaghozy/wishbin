import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:wishbin/features/wishlist/data/models/wishlist_model.dart';

class WishlistDetailsHeader extends StatelessWidget {
  final WishlistModel wishlist;
  final VoidCallback? onShare;
  final VoidCallback? onDelete;
  final VoidCallback? onEdit;
  final Color? iconColor;

  const WishlistDetailsHeader({
    super.key,
    required this.wishlist,
    this.onShare,
    this.onDelete,
    this.onEdit,

    this.iconColor,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 280,
      width: double.infinity,
      child: Stack(
        fit: StackFit.expand,
        children: [
          // Background Image
          Image.asset(wishlist.image, fit: BoxFit.cover),

          // Dark Overlay
          Container(color: Colors.black.withValues(alpha: 0.20)),

          // Top Actions
          Positioned(
            top: MediaQuery.of(context).padding.top + 10,
            left: 20,
            right: 20,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                _actionButton(
                  icon: Icons.replay_rounded,
                  onTap: () => Navigator.pop(context),
                  iconColor: iconColor,
                ),

                Row(
                  children: [
                    _actionButton(
                      icon: Icons.shortcut_rounded,
                      onTap: onShare,
                      iconColor: iconColor,
                    ),
                    const Gap(12),
                    _actionButton(
                      icon: Icons.delete_outline_rounded,
                      onTap: onDelete,
                      iconColor: Color(0xffC52D2D),
                    ),
                  ],
                ),
              ],
            ),
          ),

          // Edit Image Button
          Positioned(
            bottom: 12,
            right: 16,
            child: _actionButton(
              icon: Icons.edit_outlined,
              onTap: onEdit,
              iconColor: iconColor,
            ),
          ),
        ],
      ),
    );
  }

  Widget _actionButton({
    required IconData icon,
    required VoidCallback? onTap,
    Color? iconColor,
  }) {
    return Material(
      color: Colors.white,
      shape: const CircleBorder(),
      child: InkWell(
        customBorder: const CircleBorder(),
        onTap: onTap,
        child: SizedBox(
          width: 34,
          height: 34,
          child: Icon(
            icon,
            size: 20,
            color: iconColor ?? const Color(0xff252525),
          ),
        ),
      ),
    );
  }
}
