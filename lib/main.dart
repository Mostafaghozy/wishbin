import 'package:flutter/material.dart';
import 'package:wishbin/core/themes/app_theme.dart';
import 'package:wishbin/features/auth/views/chose_password.dart';
import 'package:wishbin/features/auth/views/done_view.dart';
import 'package:wishbin/features/auth/views/login_view.dart';
import 'package:wishbin/features/auth/views/otp_view.dart';
import 'package:wishbin/features/auth/views/reset_password_view.dart';
import 'package:wishbin/features/auth/views/sign_up_view.dart';
import 'package:wishbin/root.dart';
import 'package:wishbin/splash_view.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Wishbin',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light,
      themeMode: AppTheme.themeMode,
      home: const Root(),
    );
  }
}
