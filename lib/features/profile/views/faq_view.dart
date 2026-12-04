import 'package:flutter/material.dart';
import '../widgets/profile_subpage_scaffold.dart';

class FaqView extends StatelessWidget {
  const FaqView({super.key});

  static const _items = <(String, String)>[
    (
      'How do I create a wishlist?',
      'Open Wishlist and use the add button to create your list.',
    ),
    (
      'Can I share my wishlist?',
      'Use the share option on your wishlist to share it with friends.',
    ),
    ('How do I add friends?', 'Open Friends and use the add-friend action.'),
  ];

  @override
  Widget build(BuildContext context) {
    return ProfileSubpageScaffold(
      child: Card(
        color: Colors.white,
        child: ExpansionPanelList.radio(
          children: [
            for (final item in _items)
              ExpansionPanelRadio(
                value: item.$1,
                headerBuilder: (_, __) => ListTile(title: Text(item.$1)),
                body: Padding(
                  padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
                  child: Align(
                    alignment: Alignment.centerLeft,
                    child: Text(item.$2),
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}
