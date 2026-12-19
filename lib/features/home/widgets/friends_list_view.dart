import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:wishbin/features/home/data/models/friend_model.dart';
import 'package:wishbin/features/home/widgets/friend_item.dart';

class FriendsListView extends StatelessWidget {
  const FriendsListView({super.key});

  static const List<FriendModel> friends = [
    FriendModel(name: 'moghozy2'),
    FriendModel(name: 'Mostafagh29', image: 'assets/home/Friend.jpg'),
    FriendModel(name: 'Olakhaled22', image: 'assets/home/Friend.jpg'),
    FriendModel(name: 'mohamed55', image: 'assets/home/Friend.jpg'),
    FriendModel(name: 'Amiira45', image: 'assets/home/Friend.jpg'),
    FriendModel(name: 'mohamed'),
  ];

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 125,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 10),
        physics: const BouncingScrollPhysics(),
        itemCount: friends.length,
        separatorBuilder: (context, index) => const Gap(10),
        itemBuilder: (context, index) {
          return FriendItem(
            friend: friends[index],
            onTap: () {
              // Open Friend Profile
            },
          );
        },
      ),
    );
  }
}
