import 'package:flutter/material.dart';
import 'package:perfect_wedding_planner/index.dart';

class AppTheme {
  // Private constructor
  AppTheme._();

  // Singleton instance
  static final AppTheme _instance = AppTheme._();

  // Getter to access the instance
  factory AppTheme() => _instance;

  final ThemeData pinkTheme = ThemeData(
    brightness: Brightness.light,
    scaffoldBackgroundColor: Colors.white,
    primaryColor: AppColors.pinkPrimary,
    primarySwatch: AppColors.pinkPrimarySwatch,
    appBarTheme: AppBarTheme(
      backgroundColor: Colors.white,
      foregroundColor: AppColors.cTextDark,
    ),
    textTheme: const TextTheme(
      bodyMedium: TextStyle(color: AppColors.cTextDark),
    ),
  );

  final ThemeData blueTheme = ThemeData(
    brightness: Brightness.light,
    scaffoldBackgroundColor: Colors.white,
    primaryColor: AppColors.bluePrimary,
    primarySwatch: AppColors.bluePrimarySwatch,
    appBarTheme: AppBarTheme(
      backgroundColor: Colors.white,
      foregroundColor: AppColors.cTextDark,
    ),
    textTheme: const TextTheme(
      bodyMedium: TextStyle(color: AppColors.cTextDark),
    ),
  );

  final ThemeData greenTheme = ThemeData(
    brightness: Brightness.light,
    scaffoldBackgroundColor: Colors.white,
    primaryColor: AppColors.greenPrimary,
    primarySwatch: AppColors.greenPrimarySwatch,
    appBarTheme: AppBarTheme(
      backgroundColor: Colors.white,
      foregroundColor: AppColors.cTextDark,
    ),
    textTheme: const TextTheme(
      bodyMedium: TextStyle(color: AppColors.cTextDark),
    ),
  );

  final ThemeData orangeTheme = ThemeData(
    brightness: Brightness.light,
    scaffoldBackgroundColor: Colors.white,
    primaryColor: AppColors.orangePrimary,
    primarySwatch: AppColors.orangePrimarySwatch,
    appBarTheme: AppBarTheme(
      backgroundColor: Colors.white,
      foregroundColor: AppColors.cTextDark,
    ),
    textTheme: const TextTheme(
      bodyMedium: TextStyle(color: AppColors.cTextDark),
    ),
  );
}
