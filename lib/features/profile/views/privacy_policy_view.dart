import 'package:flutter/material.dart';
import '../widgets/profile_subpage_scaffold.dart';

class PrivacyPolicyView extends StatelessWidget {
  const PrivacyPolicyView({super.key});

  @override
  Widget build(BuildContext context) {
    return const ProfileSubpageScaffold(
      child: Card(
        color: Colors.white,
        child: Padding(
          padding: EdgeInsets.all(18),
          child: Text(
            'Privacy Policy\n\n'
            'This page should contain the official Wishbin privacy policy. '
            'Explain what information the app collects, why it is used, how it is stored, '
            'and how users can request deletion or contact support.\n\n'
            'Replace this placeholder with your approved policy before publishing.',
          ),
        ),
      ),
    );
  }
}
