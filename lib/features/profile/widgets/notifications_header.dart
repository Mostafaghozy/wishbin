import 'package:flutter/material.dart';
import 'package:wishbin/shared/custom_text.dart';

class NotificationsHeader extends StatelessWidget {
  final bool hasUnreadNotifications;
  final VoidCallback? onMarkAllAsRead;

  const NotificationsHeader({
    super.key,
    required this.hasUnreadNotifications,
    this.onMarkAllAsRead,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(8, 8, 16, 0),
      child: Row(
        children: [
          IconButton(
            onPressed: () => Navigator.pop(context),
            icon: const Icon(Icons.undo_rounded),
          ),
          const Expanded(
            child: CustomText(
              text: 'Notifications',
              size: 16,
              align: TextAlign.center,
            ),
          ),
          TextButton(
            onPressed: hasUnreadNotifications ? onMarkAllAsRead : null,
            child: CustomText(
              text: 'Mark as read',
              size: 12,
              color: hasUnreadNotifications
                  ? const Color(0xff717950)
                  : Colors.grey.shade500,
            ),
          ),
        ],
      ),
    );
  }
}
