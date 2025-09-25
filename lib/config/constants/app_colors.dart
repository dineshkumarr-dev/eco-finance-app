import 'package:flutter/material.dart';

// @immutable
// abstract class AppColors {
//   const AppColors._();

//   static const lightPrimary = Colors.blue;
//   static const lightBackground = Colors.white;
//   static const darkPrimary = Colors.blueAccent;
//   static const darkBackground = Colors.black;
// }


@immutable
abstract class AppColors {
  const AppColors._();

  // Primary colors
  static const Color lightPrimary = Color(0xFF1A73E8);
  static const Color darkPrimary = Color(0xFF4A90E2);

  // Backgrounds
  static const Color lightBackground = Color(0xFFF5F7FA);
  static const Color darkBackground = Colors.black;

  // Text colors
  static const Color lightTextPrimary = Color(0xFF212121);
  static const Color darkTextPrimary = Colors.white;
  static const Color darkTextSecondary= Colors.grey;

  // Accent Colors
  static const Color successGreen = Color(0xFF4CAF50);
  static const Color warningOrange = Color(0xFFFFA726);
  static const Color errorRed = Color(0xFFEF5350);

  // Additional consistent grays
  static const Color lightGrey = Color(0xFFBDBDBD);
  static const Color darkGrey = Color(0xFF757575);

  // Eco related greens
  static final Color ecoGreenLight = Colors.green.shade700;
  static final Color ecoGreenDark = Colors.green.shade900;
}
