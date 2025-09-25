import 'package:flutter/material.dart';
import '../../shared/core_imports.dart';

@immutable
abstract class AppTheme {
  const AppTheme._();

  // static final ThemeData lightTheme = ThemeData(
  //   brightness: Brightness.light,
  //   primaryColor: AppColors.lightPrimary,
  //   scaffoldBackgroundColor: AppColors.lightBackground,
  //   fontFamily: 'Ubuntu',
  //   useMaterial3: true,
  // );

  // static final ThemeData darkTheme = ThemeData(
  //   brightness: Brightness.dark,
  //   primaryColor: AppColors.darkPrimary,
  //   scaffoldBackgroundColor: AppColors.darkBackground,
  //   fontFamily: 'Ubuntu',
  //   useMaterial3: true,
  // );

  static final ThemeData lightTheme = ThemeData(
    brightness: Brightness.light,
    primaryColor: AppColors.lightPrimary,
    scaffoldBackgroundColor: AppColors.lightBackground,
    fontFamily: 'Ubuntu',
    useMaterial3: true,
    colorScheme: ColorScheme.light(
      primary: AppColors.lightPrimary,
      surface: AppColors.lightBackground,
      onPrimary: Colors.white,
      onSurface: AppColors.lightTextPrimary,
      error: AppColors.errorRed,
      secondary: AppColors.warningOrange,
    ),
    textTheme: TextTheme(
      bodyLarge: TextStyle(color: AppColors.lightTextPrimary),
      bodyMedium: TextStyle(color: AppColors.lightGrey),
    ),
  );

  static final ThemeData darkTheme = ThemeData(
    brightness: Brightness.dark,
    primaryColor: AppColors.darkPrimary,
    scaffoldBackgroundColor: AppColors.darkBackground,
    fontFamily: 'Ubuntu',
    useMaterial3: true,
    colorScheme: ColorScheme.dark(
      primary: AppColors.darkPrimary,
      surface: AppColors.darkBackground,
      onPrimary: AppColors.darkTextPrimary,
      onSurface: AppColors.darkTextSecondary,
      error: AppColors.errorRed,
      secondary: AppColors.successGreen,
    ),
    textTheme: TextTheme(
      bodyLarge: TextStyle(color: AppColors.darkTextPrimary),
      bodyMedium: TextStyle(color: AppColors.darkGrey),
    ),
  );
}
