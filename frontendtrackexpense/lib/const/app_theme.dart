import 'package:flutter/material.dart';
import 'package:frontendtrackexpense/const/app_color.dart';

class AppTheme {
  //Light Theme
  static final lightTheme = ThemeData(
    // useMaterial3: true,
    scaffoldBackgroundColor: const Color(0xFFF8F9FB),
    colorScheme: ColorScheme.fromSeed(
      seedColor: AppColors.primary,
      brightness: Brightness.light,
      primary: AppColors.primary,
      secondary: AppColors.secondary,
      tertiary: AppColors.tertiary,
    ),
  );

  //Dark Theme
  static final darkTheme = ThemeData(
    scaffoldBackgroundColor: const Color.fromARGB(255, 7, 7, 7),
    // useMaterial3: true,
    colorScheme: ColorScheme.fromSeed(
      seedColor: AppColors.primaryDark,
      brightness: Brightness.dark,
      primary: AppColors.primaryDark,
      secondary: AppColors.secondaryDark,
      tertiary: AppColors.tertiaryDark,
    ),
  );
}
