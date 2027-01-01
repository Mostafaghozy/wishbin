import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:wishbin/features/auth/widgets/custom_form_filed.dart';
import 'package:wishbin/shared/custom_text.dart';

import '../widgets/profile_subpage_scaffold.dart';

class EditProfileView extends StatefulWidget {
  const EditProfileView({
    super.key,
    required this.username,
    required this.email,
  });

  final String username;
  final String email;

  @override
  State<EditProfileView> createState() => _EditProfileViewState();
}

class _EditProfileViewState extends State<EditProfileView> {
  late final TextEditingController _usernameController;
  late final TextEditingController _emailController;

  @override
  void initState() {
    super.initState();
    _usernameController = TextEditingController(text: widget.username);
    _emailController = TextEditingController(text: widget.email);
  }

  @override
  void dispose() {
    _usernameController.dispose();
    _emailController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ProfileSubpageScaffold(
      title: CustomText(text: "Edit Account"),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Material(
            color: Colors.white,
            borderRadius: BorderRadius.circular(12),
            elevation: 1,
            child: InkWell(
              onTap: () => FocusScope.of(context).unfocus(),
              borderRadius: BorderRadius.circular(12),
              child: Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 15,
                  vertical: 10,
                ),
                child: Row(
                  children: [
                    Stack(
                      clipBehavior: Clip.none,
                      children: [
                        const CircleAvatar(
                          radius: 18,
                          backgroundColor: Color(0xFF7D8660),
                          child: Icon(
                            Icons.person,
                            size: 25,
                            color: Colors.white,
                          ),
                        ),
                        Positioned(
                          top: -3,
                          right: -3,
                          child: Container(
                            width: 15,
                            height: 15,
                            decoration: BoxDecoration(
                              color: Colors.white,
                              shape: BoxShape.circle,
                              border: Border.all(
                                color: const Color(0xFFE6E8DE),
                              ),
                            ),
                            child: const Icon(
                              Icons.edit_outlined,
                              size: 9,
                              color: Color(0xFF7D8660),
                            ),
                          ),
                        ),
                      ],
                    ),
                    const Gap(12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          CustomText(
                            text: _usernameController.text,
                            size: 14,
                            weight: FontWeight.w700,
                          ),
                          const Gap(3),
                          CustomText(
                            text: _emailController.text,
                            size: 12,
                            weight: FontWeight.w600,
                            color: Colors.grey.shade700,
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
          const Gap(16),
          CustomText(
            text: 'Email',
            size: 13,
            weight: FontWeight.w600,
            color: Colors.grey.shade800,
          ),
          const Gap(6),
          CustomFormFiled(
            controller: _emailController,
            hintText: 'Email',
            isPassword: false,
            readOnly: true,
            keyboardType: TextInputType.emailAddress,
            fillColor: const Color(0xFFE5E8DF),
            textColor: Colors.black54,
          ),
          const Gap(14),
          CustomText(
            text: 'Username',
            size: 13,
            weight: FontWeight.w600,
            color: Colors.grey.shade800,
          ),
          const Gap(6),
          CustomFormFiled(
            controller: _usernameController,
            hintText: 'Username',
            isPassword: false,
            textInputAction: TextInputAction.done,
            suffixIcon: const Icon(
              Icons.edit_outlined,
              size: 18,
              color: Colors.black87,
            ),
          ),
          const Gap(18),
          OutlinedButton.icon(
            onPressed: () {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text('Account deactivation is not connected yet.'),
                ),
              );
            },
            icon: const Icon(Icons.person_remove_alt_1_outlined, size: 18),
            label: const Text('Deactivate Account'),
            style: OutlinedButton.styleFrom(
              foregroundColor: const Color(0xFFE32222),
              side: const BorderSide(color: Color(0xFFE32222), width: 1.5),
              minimumSize: const Size.fromHeight(44),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(11),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
