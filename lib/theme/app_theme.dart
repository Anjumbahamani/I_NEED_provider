import 'package:flutter/material.dart';

const Color kPrimaryColor = Color(0xFF2563EB);
const Color kBackgroundColor = Color(0xFFE5E7EB);
const Color kCardColor = Colors.white;
const Color kTextPrimary = Color(0xFF111827);
const Color kTextSecondary = Color(0xFF6B7280);
const Color kBorderColor = Color(0xFFE5E7EB);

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

class AppTextStyles {
  static const title = TextStyle(
    fontSize: 22,
    fontWeight: FontWeight.w600,
    color: kTextPrimary,
  );

  static const subtitle = TextStyle(
    fontSize: 13,
    fontWeight: FontWeight.w500,
    color: kTextSecondary,
  );

  static const label = TextStyle(
    fontSize: 12,
    fontWeight: FontWeight.w500,
    color: kTextSecondary,
  );

  static const value = TextStyle(
    fontSize: 14,
    fontWeight: FontWeight.w600,
    color: kTextPrimary,
  );
}
