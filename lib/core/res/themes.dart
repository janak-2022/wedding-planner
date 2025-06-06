import 'package:flutter/material.dart';
import 'package:perfect_wedding_planner/index.dart';

class AppTheme with ThemeMixin {
  AppTheme._();

  static final AppTheme _instance = AppTheme._();

  factory AppTheme() => _instance;

  ThemeData pinkTheme(BuildContext context) => createTheme(
    context,
    primaryColor: AppColors.pinkPrimary,
    primaryDarkColor: AppColors.pinkPrimaryDark,
    primarySwatch: AppColors.pinkPrimarySwatch,
  );

  ThemeData blueTheme(BuildContext context) => createTheme(
    context,
    primaryColor: AppColors.bluePrimary,
    primaryDarkColor: AppColors.bluePrimaryDark,
    primarySwatch: AppColors.bluePrimarySwatch,
  );

  ThemeData greenTheme(BuildContext context) => createTheme(
    context,
    primaryColor: AppColors.greenPrimary,
    primaryDarkColor: AppColors.greenPrimaryDark,
    primarySwatch: AppColors.greenPrimarySwatch,
  );

  ThemeData orangeTheme(BuildContext context) => createTheme(
    context,
    primaryColor: AppColors.orangePrimary,
    primaryDarkColor: AppColors.orangePrimaryDark,
    primarySwatch: AppColors.orangePrimarySwatch,
  );
}
