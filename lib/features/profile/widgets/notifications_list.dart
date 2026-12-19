import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:wishbin/features/profile/widgets/notification_card.dart';

class NotificationsList extends StatelessWidget {
  const NotificationsList({super.key});

  static const List<String> notifications = [
    'YSL Libre Product pay done',
    'YSL Libre Product pay done',
    'YSL Libre Product pay done',
    'YSL Libre Product pay done',
    'YSL Libre Product pay done',
    'YSL Libre Product pay done',
    'YSL Libre Product pay done',
    'YSL Libre Product pay done',
    'YSL Libre Product pay done',
  ];

  @override
  Widget build(BuildContext context) {
    return ListView.separated(
      padding: const EdgeInsets.fromLTRB(16, 0, 16, 20),
      itemCount: notifications.length,
      separatorBuilder: (_, _) => const Gap(10),
      itemBuilder: (_, index) {
        return NotificationCard(
          title: notifications[index],
          date: '01 oct 2022 2:33 PM',
          onTap: () {},
        );
      },
    );
  }
}
