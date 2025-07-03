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

  TextTheme get _textTheme => TextTheme(bodyMedium: TextStyle(color: AppColors.cTextDark));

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
      prefixIconConstraints: BoxConstraints(minWidth: 46, maxWidth: 46),
      contentPadding: EdgeInsets.symmetric(vertical: 14, horizontal: 14),
      hintStyle: context.textStyles.textStyle16.copyWith(
        fontWeight: FontWeight.w500,
        color: AppColors.cTextLight,
      ),
      errorStyle: context.textStyles.textStyle12.copyWith(
        fontWeight: FontWeight.w500,
        color: Theme.of(context).colorScheme.error,
      ),
    );
  }

  DatePickerThemeData _datePickerThemeData(Color primaryColor) {
    return DatePickerThemeData(
      backgroundColor: Colors.white,
      elevation: 4,
      headerBackgroundColor: primaryColor,
      headerForegroundColor: Colors.white,
      rangePickerBackgroundColor: Colors.grey.shade100,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      dayForegroundColor: WidgetStateColor.resolveWith((states) {
        if (states.contains(WidgetState.selected)) {
          return Colors.white;
        } else if (states.contains(WidgetState.disabled)) {
          return Colors.grey.shade400;
        }
        return Colors.black;
      }),
      dayBackgroundColor: WidgetStateColor.resolveWith((states) {
        if (states.contains(WidgetState.selected)) {
          return primaryColor;
        }
        return Colors.transparent;
      }),
      todayForegroundColor: WidgetStateColor.resolveWith((states) {
        if (states.contains(WidgetState.selected)) {
          return Colors.white;
        }
        return primaryColor;
      }),
      todayBackgroundColor: WidgetStateColor.resolveWith((states) {
        if (states.contains(WidgetState.selected)) {
          return primaryColor;
        }
        return Colors.transparent;
      }),
      yearForegroundColor: WidgetStateColor.resolveWith((states) {
        if (states.contains(WidgetState.selected)) {
          return Colors.white;
        } else if (states.contains(WidgetState.disabled)) {
          return Colors.grey.shade400;
        }
        return Colors.black;
      }),
      yearBackgroundColor: WidgetStateColor.resolveWith((states) {
        if (states.contains(WidgetState.selected)) {
          return primaryColor;
        }
        return Colors.transparent;
      }),
      yearStyle: const TextStyle(fontSize: 14),
      dayStyle: const TextStyle(fontSize: 14),
      weekdayStyle: const TextStyle(
        fontWeight: FontWeight.w600,
        color: Colors.grey,
      ),
      cancelButtonStyle: TextButton.styleFrom(
        foregroundColor: primaryColor,
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
      ),
      confirmButtonStyle: TextButton.styleFrom(
        foregroundColor: primaryColor,
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
      ),
    );
  }

  TimePickerThemeData _timePickerThemeData(Color primaryColor) {
    return TimePickerThemeData(
      padding: EdgeInsets.fromLTRB(20, 20, 20, 0),
      backgroundColor: Colors.white,
      hourMinuteColor: primaryColor,
      dialHandColor: primaryColor,
      dialBackgroundColor: Colors.white,
      dialTextColor: WidgetStateColor.resolveWith((states) {
        if (states.contains(WidgetState.selected)) {
          return Colors.white; // color of selected time
        }
        return AppColors.cTextDark; // color of unselected time
      }),
      dayPeriodColor: primaryColor,
      dayPeriodTextColor: WidgetStateColor.resolveWith((states) {
        if (states.contains(WidgetState.selected)) {
          return Colors.white; // color of selected time
        }
        return AppColors.cTextDark; // color of unselected time
      }),
      entryModeIconColor: primaryColor,
      hourMinuteTextColor: Colors.white,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      timeSelectorSeparatorColor: WidgetStateColor.resolveWith((states) {
        if (states.contains(WidgetState.selected)) {
          return Colors.white;
        } else if (states.contains(WidgetState.disabled)) {
          return Colors.grey.shade400;
        }
        return Colors.black;
      }),
      timeSelectorSeparatorTextStyle: WidgetStateTextStyle.resolveWith((states) {
        if (states.contains(WidgetState.selected)) {
          return TextStyle(
            fontWeight: FontWeight.w600,
            color: Colors.white,
          );
        } else if (states.contains(WidgetState.disabled)) {
          return TextStyle(
            fontWeight: FontWeight.w600,
            color: Colors.grey.shade400,
          );
        }
        return TextStyle(
          fontWeight: FontWeight.w600,
          color: Colors.grey.shade400,
        );
      }),
      cancelButtonStyle: TextButton.styleFrom(
        foregroundColor: primaryColor,
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
      ),
      confirmButtonStyle: TextButton.styleFrom(
        foregroundColor: primaryColor,
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
      ),
    );
  }

  ThemeData createTheme(
    BuildContext context, {
    required Color primaryColor,
    required Color primaryDarkColor,
    required MaterialColor primarySwatch,
  }) {
    return ThemeData(
      brightness: Brightness.light,
      scaffoldBackgroundColor: Colors.white,
      primaryColor: primaryColor,
      primaryColorDark: primaryDarkColor,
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
      iconButtonTheme: IconButtonThemeData(
        style: IconButton.styleFrom(
          iconSize: 24,
          foregroundColor: primaryColor,
          padding: EdgeInsets.zero,
          minimumSize: Size.zero,
        ),
      ),
      colorScheme: ColorScheme.fromSeed(seedColor: primaryColor),
      progressIndicatorTheme: ProgressIndicatorThemeData(color: primaryColor),
      textSelectionTheme: TextSelectionThemeData(
        selectionColor: primarySwatch.shade200,
        selectionHandleColor: primarySwatch.shade200,
        cursorColor: primaryColor,
      ),
      datePickerTheme: _datePickerThemeData(primaryColor),
      timePickerTheme: _timePickerThemeData(primaryColor),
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
          padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 20),
        ),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          backgroundColor: Colors.white,
          foregroundColor: primaryColor,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(14),
          ),
          side: BorderSide(color: primaryColor),
          textStyle: context.textStyles.textStyle16.copyWith(
            fontWeight: FontWeight.w700,
            color: primaryColor,
          ),
          alignment: Alignment.center,
          elevation: 0,
          padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 20),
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
      tabBarTheme: TabBarThemeData(
        indicator: BoxDecoration(color: primaryColor),
        indicatorColor: primaryColor,
        dividerColor: Colors.transparent,
        indicatorSize: TabBarIndicatorSize.tab,
        labelPadding: EdgeInsets.symmetric(horizontal: 26),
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
      sliderTheme: SliderTheme.of(context).copyWith(
        trackHeight: 8,
        inactiveTrackColor: AppColors.cTabBackground,
        thumbColor: Colors.white,
        valueIndicatorColor: Colors.transparent,
        showValueIndicator: ShowValueIndicator.never,
        overlayShape: SliderComponentShape.noOverlay,
        activeTrackColor: primaryColor,
        year2023: false,
        thumbShape: RoundSliderThumbShape(enabledThumbRadius: 6),
        padding: EdgeInsets.zero,
      ),
    );
  }
}
