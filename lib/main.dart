import 'package:device_preview/device_preview.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:wishbin/core/themes/app_theme.dart';
import 'package:wishbin/features/auth/views/login_view.dart';
import 'package:wishbin/features/auth/views/sign_up_view.dart';
import 'package:wishbin/root.dart';
import 'package:wishbin/splash_view.dart';

void main() {
  runApp(
    DevicePreview(enabled: !kReleaseMode, builder: (context) => const MyApp()),
    // const MyApp(),
  );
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
      home: const LoginView(),
    );
  }
}
