import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:wishbin/core/constants/app_colors.dart';
import 'package:wishbin/core/constants/service_locator.dart';
import 'package:wishbin/core/network/api_exception.dart';
import 'package:wishbin/features/auth/data/models/login_request_model.dart';
import 'package:wishbin/features/auth/views/sign_up_view.dart';
import 'package:wishbin/features/auth/widgets/custom_form_filed.dart';
import 'package:wishbin/features/auth/widgets/remember_me_row.dart';
import 'package:wishbin/root.dart';
import 'package:wishbin/shared/custom_button.dart';
import 'package:wishbin/shared/custom_ink_well.dart';
import 'package:wishbin/shared/custom_text.dart';

class LoginView extends StatefulWidget {
  const LoginView({super.key});

  @override
  State<LoginView> createState() => _LoginViewState();
}

class _LoginViewState extends State<LoginView> {
  final _formKey = GlobalKey<FormState>();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  bool _isLoading = false;

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  Future<void> _login() async {
    FocusScope.of(context).unfocus();

    if (!_formKey.currentState!.validate()) {
      return;
    }

    setState(() {
      _isLoading = true;
    });

    try {
      await ServiceLocator.authRepo.login(
        LoginRequestModel(
          email: _emailController.text.trim(),
          password: _passwordController.text,
        ),
      );

      if (!mounted) return;

      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (context) => Root(initialEmail: _emailController.text.trim()),
        ),
      );
    } on ApiExceptions catch (e) {
      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(e.detail), backgroundColor: Colors.red),
      );
    } on FormatException catch (e) {
      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(e.message), backgroundColor: Colors.red),
      );
    } finally {
      if (mounted) {
        setState(() {
          _isLoading = false;
        });
      }
    }
  }

  String? _validateEmail(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'Email is required';
    }

    if (!RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$').hasMatch(value.trim())) {
      return 'Enter a valid email address';
    }

    return null;
  }

  String? _validatePassword(String? value) {
    if (value == null || value.isEmpty) {
      return 'Password is required';
    }

    return null;
  }

  @override
  Widget build(BuildContext context) {
    return CustomInkWell(
      onTap: () => FocusScope.of(context).unfocus(),
      child: Scaffold(
        body: Padding(
          padding: const EdgeInsets.only(top: 80, left: 10, right: 10),
          child: Center(
            child: LayoutBuilder(
              builder: (context, constraints) {
                return SingleChildScrollView(
                  child: ConstrainedBox(
                    constraints: BoxConstraints(
                      minHeight: constraints.maxHeight,
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        CircleAvatar(
                          backgroundColor: AppColors.primary,
                          radius: 70,
                          child: CustomText(
                            text: "Logo",
                            color: Colors.white,
                            size: 20,
                          ),
                        ),
                        Gap(20),
                        CustomText(
                          text: "Welcome to Wishbin",
                          weight: FontWeight.bold,
                          size: 24,
                        ),
                        Gap(10),
                        CustomText(
                          text:
                              "enjoy a shopping experience made just for you.",
                          weight: FontWeight.w400,
                          size: 14,
                        ),
                        Gap(30),
                        Form(
                          key: _formKey,
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              CustomText(text: "Email Address"),
                              Gap(5),
                              CustomFormFiled(
                                controller: _emailController,
                                hintText: "Enter your email address",
                                isPassword: false,
                                keyboardType: TextInputType.emailAddress,
                                textInputAction: TextInputAction.next,
                                validator: _validateEmail,
                              ),
                              Gap(20),
                              CustomText(text: "Password"),
                              Gap(5),
                              CustomFormFiled(
                                controller: _passwordController,
                                hintText: "Enter your password",
                                isPassword: true,
                                textInputAction: TextInputAction.done,
                                validator: _validatePassword,
                              ),
                              Gap(15),
                              RememberMeRow(),
                            ],
                          ),
                        ),
                        Gap(70),
                        CustomButton(
                          onPressed: _isLoading ? null : _login,
                          label: _isLoading ? "Logging in..." : "Login",
                        ),
                        if (_isLoading) ...[
                          Gap(15),
                          const Center(child: CircularProgressIndicator()),
                        ],
                        Gap(70),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            CustomText(text: "New to Wishbin?", size: 12),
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
                                    builder: (context) => const SignUpView(),
                                  ),
                                );
                              },
                              child: CustomText(
                                text: " Create an account",
                                color: AppColors.primary,
                                size: 12,
                              ),
                            ),
                          ],
                        ),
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
