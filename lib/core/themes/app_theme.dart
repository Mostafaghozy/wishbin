import 'package:flutter/material.dart';
import 'package:wishbin/core/constants/app_colors.dart';

class AppTheme {
  static final ValueNotifier<bool> darkMode = ValueNotifier<bool>(false);

  static void setDarkMode(bool value) {
    darkMode.value = value;
  }

  static ThemeMode get themeMode =>
      darkMode.value ? ThemeMode.dark : ThemeMode.light;

  static ThemeData get light {
    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.light,
      scaffoldBackgroundColor: Color(0xffF0F6D9),
      appBarTheme: const AppBarThemeData(backgroundColor: Color(0xffF0F6D9)),

      primaryColor: AppColors.primary,
      colorScheme: ColorScheme.fromSeed(
        seedColor: AppColors.primary,
        brightness: Brightness.light,
      ),
    );
  }

  //future implementation of dark theme

  // static ThemeData get dark {
  //   return ThemeData(
  //     useMaterial3: true,
  //     brightness: Brightness.dark,
  //     scaffoldBackgroundColor: AppColors.darkBackground,
  //     primaryColor: AppColors.primaryDark,
  //     colorScheme: ColorScheme.fromSeed(
  //       seedColor: AppColors.primaryDark,
  //       brightness: Brightness.dark,
  //     ),
  //     appBarTheme: const AppBarTheme(
  //       backgroundColor: AppColors.darkBackground,
  //       foregroundColor: AppColors.darkText,
  //       elevation: 0,
  //     ),
  //     cardTheme: CardThemeData(
  //       color: AppColors.darkCard,
  //       elevation: 2,
  //       margin: EdgeInsets.zero,
  //     ),
  //     textTheme: const TextTheme(
  //       bodyLarge: TextStyle(color: AppColors.darkText),
  //       bodyMedium: TextStyle(color: AppColors.darkText),
  //       bodySmall: TextStyle(color: AppColors.darkText),
  //       titleMedium: TextStyle(color: AppColors.darkText),
  //       titleLarge: TextStyle(color: AppColors.darkText),
  //     ),
  //   );
  // }
}
