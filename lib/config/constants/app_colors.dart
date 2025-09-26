import 'package:flutter/material.dart';

@immutable
abstract class AppColors {
  const AppColors._();

  static const Color lightPrimary = Color(0xFF1A73E8);
  static const Color darkPrimary = Color(0xFF4A90E2);

  static const Color lightBackground = Color(0xFFF5F7FA);
  static const Color darkBackground = Colors.black;

  static const Color lightTextPrimary = Color(0xFF212121);
  static const Color darkTextPrimary = Colors.white;
  static const Color darkTextSecondary= Colors.grey;

  static const Color successGreen = Color(0xFF4CAF50);
  static const Color warningOrange = Color(0xFFFFA726);
  static const Color errorRed = Color(0xFFEF5350);

  static const Color lightGrey = Color(0xFFBDBDBD);
  static const Color darkGrey = Color(0xFF757575);
  static const Color cardBackground = Color(0xFF212121);

  static final Color ecoGreenLight = Colors.green.shade700;
  static final Color ecoGreenDark = Colors.green.shade900;
}
