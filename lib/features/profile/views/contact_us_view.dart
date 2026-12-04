import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:wishbin/shared/custom_text.dart';

import '../widgets/profile_subpage_scaffold.dart';

class ContactUsView extends StatelessWidget {
  const ContactUsView({super.key});

  @override
  Widget build(BuildContext context) {
    return ProfileSubpageScaffold(
      title: CustomText(text: "Contact us"),
      child: Column(
        children: [
          const _ContactInfoCard(
            icon: Icon(Icons.contact_page_outlined),
            title: 'Get in Touch',
            detail:
                "Have a question, feedback, or need help with Wishbin? We're "
                "always happy to hear from you. Reach out to us through any "
                "of the channels below.",
          ),
          const Gap(12),
          const _ContactInfoCard(
            icon: Icon(Icons.phone_in_talk_outlined),
            title: 'Call us',
            detail: '+20 1123517221',
          ),
          const Gap(12),
          _ContactInfoCard(
            icon: Image.asset("assets/whatsapp.png"),
            title: 'WhatsApp',
            detail: '+20 1123517221',
          ),
          const Gap(12),
          const _ContactInfoCard(
            icon: Icon(Icons.mail_outline),
            title: 'Email',
            detail: 'abdosfwt66@gmail.com',
          ),
        ],
      ),
    );
  }
}

class _ContactInfoCard extends StatelessWidget {
  const _ContactInfoCard({
    required this.icon,
    required this.title,
    required this.detail,
  });

  final Widget icon;
  final String title;
  final String detail;

  @override
  Widget build(BuildContext context) {
    return Card(
      color: Colors.white,
      elevation: 0,
      margin: EdgeInsets.zero,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
        side: const BorderSide(color: Color(0xFFE6E8DE)),
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            icon,
            const Gap(12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  CustomText(text: title, size: 14, weight: FontWeight.w700),
                  const Gap(2),
                  CustomText(
                    text: detail,
                    color: Colors.grey,
                    size: 12,
                    weight: FontWeight.w600,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
