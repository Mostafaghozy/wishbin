import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:wishbin/core/constants/app_colors.dart';
import 'package:wishbin/core/themes/app_theme.dart';
import 'package:wishbin/shared/custom_text.dart';

class AppBarHome extends StatelessWidget implements PreferredSizeWidget {
  const AppBarHome({super.key});

  @override
  Size get preferredSize => const Size.fromHeight(85);

  @override
  Widget build(BuildContext context) {
    return AppBar(
      automaticallyImplyLeading: false,
      elevation: 0,
      toolbarHeight: 85,
      titleSpacing: 16,

      title: Row(
        children: [
          // Profile Image
          const CircleAvatar(
            radius: 22,
            backgroundColor: Color(0xff777D4D),
            child: Icon(Icons.person, size: 40, color: Color(0xffF0F7D9)),
          ),

          const SizedBox(width: 14),

          // Welcome Text
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                CustomText(
                  text: 'Welcome Back,',
                  size: 13,
                  weight: FontWeight.w600,
                  color: Colors.grey.shade800,
                ),
                SizedBox(height: 3),
                CustomText(
                  text: 'Abdoswft22',
                  size: 14,
                  color: Color(0xff252525),
                ),
              ],
            ),
          ),
        ],
      ),

      // Notification Icon
      actions: [
        IconButton(
          onPressed: () {
            // Navigate to notifications
          },
          icon: const Icon(
            Icons.notifications_none_outlined,
            size: 30,
            color: Color(0xff252525),
          ),
        ),
        const Gap(12),
      ],
    );
  }
}
