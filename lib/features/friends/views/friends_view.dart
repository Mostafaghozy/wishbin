import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:wishbin/features/friends/widgets/friends_header.dart';
import 'package:wishbin/features/friends/widgets/friends_list.dart';

class FriendsView extends StatelessWidget {
  const FriendsView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            const FriendsHeader(friendCount: 6),
            const Gap(14),
            const Expanded(child: FriendsList()),
          ],
        ),
      ),
    );
  }
}
