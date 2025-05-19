import 'package:flutter/material.dart';
import 'package:perfect_wedding_planner/index.dart';

class AppTheme with ThemeMixin {
  AppTheme._();

  static final AppTheme _instance = AppTheme._();

  factory AppTheme() => _instance;

  ThemeData pinkTheme(BuildContext context) => createTheme(
    context,
    primaryColor: AppColors.pinkPrimary,
    primarySwatch: AppColors.pinkPrimarySwatch,
  );

  ThemeData blueTheme(BuildContext context) => createTheme(
    context,
    primaryColor: AppColors.bluePrimary,
    primarySwatch: AppColors.bluePrimarySwatch,
  );

  ThemeData greenTheme(BuildContext context) => createTheme(
    context,
    primaryColor: AppColors.greenPrimary,
    primarySwatch: AppColors.greenPrimarySwatch,
  );

  ThemeData orangeTheme(BuildContext context) => createTheme(
    context,
    primaryColor: AppColors.orangePrimary,
    primarySwatch: AppColors.orangePrimarySwatch,
  );
}
