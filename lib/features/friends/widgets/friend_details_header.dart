import 'package:flutter/material.dart';
import 'package:wishbin/shared/custom_text.dart';

class FriendDetailsHeader extends StatelessWidget {
  const FriendDetailsHeader({super.key});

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
              text: 'Friend Details',
              size: 16,
              align: TextAlign.center,
            ),
          ),
          const SizedBox(width: 48),
        ],
      ),
    );
  }
}
