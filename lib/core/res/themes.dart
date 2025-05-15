import 'package:flutter/material.dart';
import 'package:perfect_wedding_planner/index.dart';

class AppTheme {
  // Private constructor
  AppTheme._();

  // Singleton instance
  static final AppTheme _instance = AppTheme._();

  // Getter to access the instance
  factory AppTheme() => _instance;

  ThemeData getLightTheme(BuildContext context) {
    return ThemeData(
      fontFamily: 'OpenSans',
      primarySwatch: AppColors.primarySwatch,
      /*primaryColor: AppColors.cSecondary,
      scaffoldBackgroundColor: AppColors.cOffWhite,
      appBarTheme: AppBarTheme(
        backgroundColor: AppColors.cOffWhite,
        foregroundColor: AppColors.cPrimary,
        iconTheme: IconThemeData(color: AppColors.cPrimary),
        centerTitle: true,
        titleTextStyle: TextStyle(
          fontFamily: 'OpenSans',
          fontWeight: FontWeight.w600,
          fontSize: 20,
          letterSpacing: 0.17,
          color: AppColors.cPrimary,
        ),
        actionsIconTheme: IconThemeData(color: AppColors.cPrimary),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColors.cSecondary,
          foregroundColor: Colors.white,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(10),
          ),
        ),
      ),
      textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(foregroundColor: AppColors.cSecondary),
      ),
      floatingActionButtonTheme: FloatingActionButtonThemeData(
        backgroundColor: AppColors.cSecondary,
        foregroundColor: Colors.white,
      ),
      inputDecorationTheme: InputDecorationTheme(
        isCollapsed: true,
        filled: true,
        fillColor: AppColors.cWhite,
        errorMaxLines: 3,
        prefixIconColor: AppColors.cPrimary,
        suffixIconColor: AppColors.cPrimary,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: BorderSide(color: AppColors.cGreyLight, width: 1),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: BorderSide(color: AppColors.cGreyLight, width: 1),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: BorderSide(color: AppColors.cBlack, width: 1),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: BorderSide(color: AppColors.cRed, width: 1),
        ),
        disabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: BorderSide(color: AppColors.cGreyLight, width: 1),
        ),
        contentPadding: EdgeInsets.symmetric(vertical: 14, horizontal: 14),
        hintStyle: context.textStyles.textStyle16.copyWith(
          fontWeight: FontWeight.w500,
          color: AppColors.cGreyMid,
        ),
        errorStyle: context.textStyles.textStyle12.copyWith(
          fontWeight: FontWeight.w500,
          color: AppColors.cRed,
        ),
      ),*/
    );
  }
}
