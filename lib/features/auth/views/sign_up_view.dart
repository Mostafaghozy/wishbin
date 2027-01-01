import 'package:flutter/material.dart';
import 'package:gap/gap.dart';

import 'package:wishbin/core/constants/app_colors.dart';
import 'package:wishbin/core/constants/service_locator.dart';

import 'package:wishbin/core/network/api_exception.dart';

import 'package:wishbin/features/auth/views/login_view.dart';
import 'package:wishbin/features/auth/widgets/custom_form_filed.dart';
import 'package:wishbin/features/auth/data/models/register_request_model.dart';
import 'package:wishbin/root.dart';

import 'package:wishbin/shared/custom_app_bar.dart';
import 'package:wishbin/shared/custom_button.dart';
import 'package:wishbin/shared/custom_ink_well.dart';
import 'package:wishbin/shared/custom_text.dart';

class SignUpView extends StatefulWidget {
  const SignUpView({super.key});

  @override
  State<SignUpView> createState() => _SignUpViewState();
}

class _SignUpViewState extends State<SignUpView> {
  final _formKey = GlobalKey<FormState>();

  final _firstNameController = TextEditingController();
  final _lastNameController = TextEditingController();
  final _usernameController = TextEditingController();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();

  bool _isLoading = false;

  @override
  void dispose() {
    _firstNameController.dispose();
    _lastNameController.dispose();
    _usernameController.dispose();
    _emailController.dispose();
    _passwordController.dispose();

    super.dispose();
  }

  Future<void> _signUp() async {
    FocusScope.of(context).unfocus();

    if (!_formKey.currentState!.validate()) {
      return;
    }

    setState(() {
      _isLoading = true;
    });

    try {
      final request = RegisterRequestModel(
        firstName: _firstNameController.text.trim(),
        lastName: _lastNameController.text.trim(),
        username: _usernameController.text.trim(),
        email: _emailController.text.trim(),
        password: _passwordController.text,
      );

      await ServiceLocator.authRepo.register(request);

      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Account created successfully!'),
          backgroundColor: Colors.green,
        ),
      );

      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (context) => Root(
            initialUsername: request.username,
            initialEmail: request.email,
          ),
        ),
      );
    } on ApiExceptions catch (e) {
      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(e.detail), backgroundColor: Colors.red),
      );
    } catch (e) {
      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Something went wrong: $e'),
          backgroundColor: Colors.red,
        ),
      );
    } finally {
      if (mounted) {
        setState(() {
          _isLoading = false;
        });
      }
    }
  }

  String? _validateRequired(String? value, String fieldName) {
    if (value == null || value.trim().isEmpty) {
      return '$fieldName is required';
    }

    return null;
  }

  String? _validateEmail(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'Email is required';
    }

    final emailRegex = RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$');

    if (!emailRegex.hasMatch(value.trim())) {
      return 'Enter a valid email address';
    }

    return null;
  }

  String? _validatePassword(String? value) {
    if (value == null || value.isEmpty) {
      return 'Password is required';
    }

    if (value.length < 8) {
      return 'Password must be at least 8 characters';
    }

    return null;
  }

  @override
  Widget build(BuildContext context) {
    return CustomInkWell(
      onTap: () => FocusScope.of(context).unfocus(),
      child: Scaffold(
        appBar: PreferredSize(
          preferredSize: const Size.fromHeight(kToolbarHeight),
          child: CustomAppBar(),
        ),
        body: Center(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 10),
            child: LayoutBuilder(
              builder: (context, constraints) {
                return Form(
                  key: _formKey,
                  child: SingleChildScrollView(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        const CustomText(
                          text: "Start with Wishbin",
                          weight: FontWeight.bold,
                          size: 24,
                        ),
                        const Gap(10),
                        const CustomText(
                          text: "Discover products, that match your need",
                          weight: FontWeight.w400,
                          size: 14,
                        ),
                        const Gap(30),

                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const CustomText(text: "First Name"),
                            const Gap(5),
                            CustomFormFiled(
                              controller: _firstNameController,
                              hintText: "Enter first name",
                              isPassword: false,
                              validator: (value) =>
                                  _validateRequired(value, 'First name'),
                              textInputAction: TextInputAction.next,
                            ),

                            const Gap(30),
                            const CustomText(text: "Last Name"),
                            const Gap(5),
                            CustomFormFiled(
                              controller: _lastNameController,
                              hintText: "Enter last name",
                              isPassword: false,
                              validator: (value) =>
                                  _validateRequired(value, 'Last name'),
                              textInputAction: TextInputAction.next,
                            ),

                            const Gap(30),
                            const CustomText(text: "Username"),
                            const Gap(5),
                            CustomFormFiled(
                              controller: _usernameController,
                              hintText: "Enter Username",
                              isPassword: false,
                              validator: (value) =>
                                  _validateRequired(value, 'Username'),
                              textInputAction: TextInputAction.next,
                            ),

                            const Gap(30),
                            const CustomText(text: "Email Address"),
                            const Gap(5),
                            CustomFormFiled(
                              controller: _emailController,
                              hintText: "Enter your email address",
                              isPassword: false,
                              keyboardType: TextInputType.emailAddress,
                              validator: _validateEmail,
                              textInputAction: TextInputAction.next,
                            ),

                            const Gap(20),
                            const CustomText(text: "Password"),
                            const Gap(5),
                            CustomFormFiled(
                              controller: _passwordController,
                              hintText: "Enter your password",
                              isPassword: true,
                              validator: _validatePassword,
                              textInputAction: TextInputAction.done,
                            ),
                          ],
                        ),

                        const Gap(40),

                        CustomButton(
                          onPressed: _isLoading ? null : _signUp,
                          label: "Signup",
                        ),

                        if (_isLoading) ...[
                          const Gap(15),
                          const CircularProgressIndicator(),
                        ],

                        const Gap(40),

                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            const CustomText(
                              text: "You have Account?",
                              size: 12,
                            ),
                            TextButton(
                              style: TextButton.styleFrom(
                                padding: EdgeInsets.zero,
                                minimumSize: Size.zero,
                                tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                              ),
                              onPressed: () {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (context) => const LoginView(),
                                  ),
                                );
                              },
                              child: CustomText(
                                text: " Sign in",
                                color: AppColors.primary,
                                size: 12,
                              ),
                            ),
                          ],
                        ),
                        const Gap(40),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
        ),
      ),
    );
  }
}
