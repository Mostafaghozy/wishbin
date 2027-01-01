import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:wishbin/core/constants/service_locator.dart';
import 'package:wishbin/core/network/api_exception.dart';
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

class ProfileView extends StatefulWidget {
  const ProfileView({
    super.key,
    this.onNotificationTap,
    this.initialUsername,
    this.initialEmail,
  });

  final VoidCallback? onNotificationTap;
  final String? initialUsername;
  final String? initialEmail;

  @override
  State<ProfileView> createState() => _ProfileViewState();
}

class _ProfileViewState extends State<ProfileView> {
  String? _username;
  String? _email;
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _username = widget.initialUsername;
    _email = widget.initialEmail;
    _isLoading = _username == null || _email == null;
    if (_isLoading) {
      _loadProfile();
    }
  }

  Future<void> _loadProfile() async {
    if (!_isLoading) {
      setState(() {
        _isLoading = true;
      });
    }

    try {
      final response = await ServiceLocator.authRepo.getCurrentUser();
      final username =
          _findProfileValue(response, 'username') ??
          _findProfileValue(response, 'displayName') ??
          _findProfileValue(response, 'fullName') ??
          _findProfileValue(response, 'name') ??
          [
            _findProfileValue(response, 'firstName'),
            _findProfileValue(response, 'lastName'),
          ].whereType<String>().join(' ');
      final email =
          _findProfileValue(response, 'email') ??
          _findProfileValue(response, 'emailAddress') ??
          widget.initialEmail;

      if (username.isEmpty || email == null) {
        throw const FormatException(
          'The profile response is missing a display name or email.',
        );
      }

      if (!mounted) return;

      setState(() {
        _username = username;
        _email = email;
      });
    } on ApiExceptions catch (e) {
      if (!mounted) return;

      debugPrint('Unable to load the signed-in profile: ${e.detail}');
    } on FormatException catch (e) {
      if (!mounted) return;

      debugPrint('Unable to parse the signed-in profile: ${e.message}');
    } finally {
      if (mounted) {
        setState(() {
          _isLoading = false;
        });
      }
    }
  }

  String? _findProfileValue(dynamic value, String key) {
    if (value is Map) {
      final normalizedKey = key
          .replaceAll(RegExp(r'[_-]'), '')
          .toLowerCase();

      for (final entry in value.entries) {
        final entryKey = entry.key;
        final entryValue = entry.value;
        final normalizedEntryKey = entryKey is String
            ? entryKey.replaceAll(RegExp(r'[_-]'), '').toLowerCase()
            : null;

        if (normalizedEntryKey == normalizedKey &&
            entryValue is String &&
            entryValue.trim().isNotEmpty) {
          return entryValue.trim();
        }
      }

      for (final child in value.values) {
        final match = _findProfileValue(child, key);
        if (match != null) return match;
      }
    } else if (value is Iterable) {
      for (final child in value) {
        final match = _findProfileValue(child, key);
        if (match != null) return match;
      }
    }

    return null;
  }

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
                    onPressed: widget.onNotificationTap,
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
                    name: _username ?? (_isLoading ? 'Loading user...' : 'User'),
                    email: _email ?? widget.initialEmail ?? '',
                    onTap: _username == null || _email == null
                        ? null
                        : () => _push(
                            context,
                            EditProfileView(
                              username: _username!,
                              email: _email!,
                            ),
                          ),
                  ),
                  if (_isLoading)
                    const LinearProgressIndicator()
                  else if (_username == null)
                    Align(
                      alignment: Alignment.centerLeft,
                      child: TextButton(
                        onPressed: _loadProfile,
                        child: const Text('Retry profile lookup'),
                      ),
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
