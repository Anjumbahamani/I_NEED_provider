import 'package:flutter/material.dart';

class AppColors {
  static const primary = Color(0xFF007FFF);
  static const background = Color(0xFFF5F5F5);
  static const textDark = Color(0xFF222222);
  static const textLight = Color(0xFF777777);
}

class AppTheme {
  static ThemeData lightTheme = ThemeData(
    scaffoldBackgroundColor: AppColors.background,
    primaryColor: AppColors.primary,
    fontFamily: 'Poppins',
    useMaterial3: true,
  );
}
