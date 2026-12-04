import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:wishbin/shared/custom_text.dart';

import '../widgets/logout_button.dart';
import '../widgets/profile_header.dart';
import '../widgets/profile_menu_item.dart';
import 'about_view.dart';
import 'change_password_view.dart';
import 'contact_us_view.dart';
import 'edit_profile_view.dart';
import 'faq_view.dart';
import 'language_view.dart';
import 'notifications_view.dart';
import 'privacy_policy_view.dart';

class ProfileView extends StatelessWidget {
  const ProfileView({super.key, this.onNotificationTap});

  final VoidCallback? onNotificationTap;

  void _push(BuildContext context, Widget page) {
    Navigator.of(context).push(MaterialPageRoute<void>(builder: (_) => page));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 12, 16, 8),
              child: Row(
                children: [
                  const CustomText(
                    text: 'Profile',
                    size: 18,
                    weight: FontWeight.w700,
                  ),
                  const Spacer(),
                  IconButton(
                    onPressed: onNotificationTap,
                    icon: const Icon(
                      Icons.notifications_none_rounded,
                      color: Colors.black,
                      size: 25,
                    ),
                  ),
                ],
              ),
            ),
            Expanded(
              child: ListView(
                padding: const EdgeInsets.fromLTRB(16, 4, 16, 20),
                children: [
                  ProfileHeader(
                    name: 'Abdosfwt22',
                    email: 'abdosfwt6@gmail.com',
                    onTap: () => _push(context, const EditProfileView()),
                  ),
                  const Gap(14),
                  ProfileMenuItem(
                    icon: Icons.info_outline,
                    title: 'About Wishbin',
                    onTap: () => _push(context, const AboutView()),
                  ),
                  ProfileMenuItem(
                    icon: Icons.language,
                    title: 'Language',
                    onTap: () => _push(context, const LanguageView()),
                  ),
                  ProfileMenuItem(
                    icon: Icons.notifications_none,
                    title: 'Notifications',
                    onTap: () => _push(context, const NotificationsView()),
                  ),
                  ProfileMenuItem(
                    icon: Icons.help_outline,
                    title: 'FAQ',
                    onTap: () => _push(context, const FaqView()),
                  ),
                  ProfileMenuItem(
                    icon: Icons.shield_outlined,
                    title: 'Privacy & Policy',
                    onTap: () => _push(context, const PrivacyPolicyView()),
                  ),
                  ProfileMenuItem(
                    icon: Icons.contact_page_outlined,
                    title: 'Contact Us',
                    onTap: () => _push(context, const ContactUsView()),
                  ),
                  ProfileMenuItem(
                    icon: Icons.more_horiz,
                    title: 'Change Password',
                    onTap: () => _push(context, const ChangePasswordView()),
                  ),
                  const Gap(15),
                  LogoutButton(
                    onLogout: () {
                      // TODO: call your logout use case/auth repository.
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text('Connect logout to your auth layer.'),
                        ),
                      );
                    },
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
