import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:perfect_wedding_planner/index.dart';

class TestStyles {
  factory TestStyles.of(BuildContext context) {
    _instance ??= TestStyles._();
    return _instance!;
  }

  TestStyles._();

  static TestStyles? _instance;

  TextStyle get textStyle => GoogleFonts.nunito(
    textStyle: TextStyle(
      color: AppColors.cTextDark,
      fontWeight: FontWeight.w400,
    ),
  );

  TextStyle get textStyle8 => textStyle.copyWith(fontSize: 8);

  TextStyle get textStyle10 => textStyle.copyWith(fontSize: 10);

  TextStyle get textStyle12 => textStyle.copyWith(fontSize: 12);

  TextStyle get textStyle14 => textStyle.copyWith(fontSize: 14);

  TextStyle get textStyle16 => textStyle.copyWith(fontSize: 16);

  TextStyle get textStyle18 => textStyle.copyWith(fontSize: 18);

  TextStyle get textStyle20 => textStyle.copyWith(fontSize: 20);

  TextStyle get textStyle22 => textStyle.copyWith(fontSize: 22);

  TextStyle get textStyle24 => textStyle.copyWith(fontSize: 24);

  TextStyle get textStyle26 => textStyle.copyWith(fontSize: 26);

  TextStyle get textStyle28 => textStyle.copyWith(fontSize: 28);

  TextStyle get textStyle30 => textStyle.copyWith(fontSize: 30);

  TextStyle get textStyle32 => textStyle.copyWith(fontSize: 32);

  TextStyle get textStyle36 => textStyle.copyWith(fontSize: 36);

  TextStyle get textStyle38 => textStyle.copyWith(fontSize: 38);

  TextStyle get textStyle40 => textStyle.copyWith(fontSize: 40);

  TextStyle get textStyle48 => textStyle.copyWith(fontSize: 48);
}
