import 'package:flutter/material.dart';
import '../widgets/profile_subpage_scaffold.dart';

class NotificationsView extends StatefulWidget {
  const NotificationsView({super.key});

  @override
  State<NotificationsView> createState() => _NotificationsViewState();
}

class _NotificationsViewState extends State<NotificationsView> {
  bool _push = true;
  bool _wishlist = true;
  bool _friends = true;

  @override
  Widget build(BuildContext context) {
    return ProfileSubpageScaffold(
      child: Card(
        color: Colors.white,
        child: Column(
          children: [
            SwitchListTile(
              title: const Text('Push Notifications'),
              value: _push,
              onChanged: (value) => setState(() => _push = value),
            ),
            const Divider(height: 1),
            SwitchListTile(
              title: const Text('Wishlist Updates'),
              value: _wishlist,
              onChanged: (value) => setState(() => _wishlist = value),
            ),
            const Divider(height: 1),
            SwitchListTile(
              title: const Text('Friends Activity'),
              value: _friends,
              onChanged: (value) => setState(() => _friends = value),
            ),
          ],
        ),
      ),
    );
  }
}
