import 'package:flutter/material.dart';
import 'package:perfect_wedding_planner/index.dart';

mixin ThemeMixin {
  AppBarTheme _appBarTheme(BuildContext context) => AppBarTheme(
    centerTitle: true,
    backgroundColor: Colors.white,
    foregroundColor: AppColors.cTextDark,
    iconTheme: IconThemeData(color: AppColors.cTextDark),
    actionsIconTheme: IconThemeData(color: AppColors.cTextDark),
    titleTextStyle: context.textStyles.textStyle24.copyWith(
      fontWeight: FontWeight.w600,
    ),
  );

  TextTheme get _textTheme =>
      TextTheme(bodyMedium: TextStyle(color: AppColors.cTextDark));

  InputDecorationTheme _inputDecorationTheme(
    BuildContext context, {
    required Color primaryColor,
  }) {
    return InputDecorationTheme(
      isCollapsed: true,
      filled: true,
      fillColor: Colors.white,
      errorMaxLines: 3,
      prefixIconColor: AppColors.cInputIcon,
      suffixIconColor: AppColors.cInputIcon,
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(10),
        borderSide: BorderSide(color: AppColors.cDivider, width: 1),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(10),
        borderSide: BorderSide(color: AppColors.cDivider, width: 1),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(10),
        borderSide: BorderSide(color: primaryColor, width: 1),
      ),
      errorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(10),
        borderSide: BorderSide(
          color: Theme.of(context).colorScheme.error,
          width: 1,
        ),
      ),
      disabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(10),
        borderSide: BorderSide(color: AppColors.cDivider, width: 1),
      ),
      contentPadding: EdgeInsets.symmetric(vertical: 14, horizontal: 14),
      hintStyle: context.textStyles.textStyle15.copyWith(
        fontWeight: FontWeight.w500,
        color: AppColors.cTextLight,
      ),
      errorStyle: context.textStyles.textStyle12.copyWith(
        fontWeight: FontWeight.w500,
        color: Theme.of(context).colorScheme.error,
      ),
    );
  }

  ThemeData createTheme(
    BuildContext context, {
    required Color primaryColor,
    required MaterialColor primarySwatch,
  }) {
    return ThemeData(
      brightness: Brightness.light,
      scaffoldBackgroundColor: Colors.white,
      primaryColor: primaryColor,
      primarySwatch: primarySwatch,
      appBarTheme: _appBarTheme(context),
      textTheme: _textTheme,
      dividerColor: AppColors.cDivider,
      dividerTheme: DividerThemeData(
        color: AppColors.cDivider,
        thickness: 1,
        space: 0,
      ),
      textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(
          foregroundColor: primaryColor,
          minimumSize: Size.zero,
          padding: EdgeInsets.zero,
          tapTargetSize: MaterialTapTargetSize.shrinkWrap,
          textStyle: context.textStyles.textStyle16.copyWith(
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
      indicatorColor: primaryColor,
      progressIndicatorTheme: ProgressIndicatorThemeData(color: primaryColor),
      textSelectionTheme: TextSelectionThemeData(
        selectionColor: primarySwatch.shade200,
        selectionHandleColor: primarySwatch.shade200,
        cursorColor: primaryColor,
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: primaryColor,
          foregroundColor: Colors.white,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(14),
          ),
          textStyle: context.textStyles.textStyle16.copyWith(
            fontWeight: FontWeight.w700,
            color: Colors.white,
          ),
          alignment: Alignment.center,
          elevation: 0,
          padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 30),
        ),
      ),
      floatingActionButtonTheme: FloatingActionButtonThemeData(
        backgroundColor: primaryColor,
        foregroundColor: Colors.white,
        shape: const CircleBorder(),
        iconSize: 32,
      ),
      inputDecorationTheme: _inputDecorationTheme(
        context,
        primaryColor: primaryColor,
      ),
      tabBarTheme: TabBarTheme(
        indicator: BoxDecoration(color: primaryColor),
        dividerColor: Colors.transparent,
        indicatorSize: TabBarIndicatorSize.tab,
        labelPadding: EdgeInsets.symmetric(horizontal: 23),
        labelColor: Colors.white,
        unselectedLabelColor: AppColors.cTextLight,
        tabAlignment: TabAlignment.center,
      ),
      dropdownMenuTheme: DropdownMenuThemeData(
        textStyle: context.textStyles.textStyle16.copyWith(
          fontWeight: FontWeight.w600,
        ),
        inputDecorationTheme: _inputDecorationTheme(
          context,
          primaryColor: primaryColor,
        ),
        menuStyle: MenuStyle(
          backgroundColor: WidgetStateProperty.all(Colors.white),
          shape: WidgetStateProperty.all(
            RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
          ),
        ),
      ),
    );
  }
}
