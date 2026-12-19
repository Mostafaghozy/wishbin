import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:wishbin/features/friends/views/friend_details_view.dart';
import 'package:wishbin/features/friends/widgets/friend_card.dart';
import 'package:wishbin/features/home/data/models/friend_model.dart';

class FriendsList extends StatelessWidget {
  const FriendsList({super.key});

  static const List<FriendModel> friends = [
    FriendModel(name: 'Sarahahmed22', image: 'assets/home/Friend.jpg'),
    FriendModel(name: 'Sarahahmed22', image: 'assets/home/Friend.jpg'),
    FriendModel(name: 'Sarahahmed22', image: 'assets/home/Friend.jpg'),
    FriendModel(name: 'Sarahahmed22', image: 'assets/home/Friend.jpg'),
    FriendModel(name: 'Sarahahmed22', image: 'assets/home/Friend.jpg'),
    FriendModel(name: 'Sarahahmed22', image: 'assets/home/Friend.jpg'),
  ];

  @override
  Widget build(BuildContext context) {
    return ListView.separated(
      padding: const EdgeInsets.fromLTRB(16, 0, 16, 20),
      itemCount: friends.length,
      separatorBuilder: (_, _) => const Gap(10),
      itemBuilder: (_, index) {
        return FriendCard(
          friend: friends[index],
          wishlistCount: 4,
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute<void>(
                builder: (_) => FriendDetailsView(friend: friends[index]),
              ),
            );
          },
        );
      },
    );
  }
}
