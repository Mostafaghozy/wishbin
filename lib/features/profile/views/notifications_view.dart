import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:wishbin/features/profile/widgets/notifications_header.dart';
import 'package:wishbin/features/profile/widgets/notifications_list.dart';

class NotificationsView extends StatefulWidget {
  const NotificationsView({super.key});

  @override
  State<NotificationsView> createState() => _NotificationsViewState();
}

class _NotificationsViewState extends State<NotificationsView> {
  bool _hasUnreadNotifications = true;

  void _markAllAsRead() {
    setState(() => _hasUnreadNotifications = false);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            NotificationsHeader(
              hasUnreadNotifications: _hasUnreadNotifications,
              onMarkAllAsRead: _markAllAsRead,
            ),
            const Gap(14),
            const Expanded(child: NotificationsList()),
          ],
        ),
      ),
    );
  }
}
