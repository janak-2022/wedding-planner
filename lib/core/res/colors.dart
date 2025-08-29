import 'package:flutter/material.dart';

class AppColors {
  static const Color pinkPrimary = Color(0xFFD9C0B7);
  static const Color pinkPrimaryDark = Color(0xFFCD8065);
  static const Color bluePrimary = Color(0xFF9CB7DF);
  static const Color bluePrimaryDark = Color(0xFF5778A8);
  static const Color greenPrimary = Color(0xFF7DA89B);
  static const Color greenPrimaryDark = Color(0xFF6E8880);
  static const Color orangePrimary = Color(0xFFFAB9B1);
  static const Color orangePrimaryDark = Color(0xFFEC8579);

  static const cTextDark = Color(0xFF181818);
  static const cTextLight = Color(0xFF8A8A8E);

  static const cRed = Color(0xFFFA6F67);
  static const black = Color(0xFF181818);

  static const cDivider = Color(0xFFE7EAEB);
  static const cInputIcon = Color(0xFF8A8A8E);
  static const cToggleBackground = Color(0xFFFAFAFA);
  static const cInfoBackground = Color(0xFFFCB6CA);
  static const cTabBackground = Color(0xFFF8F8F8);
  static const cBlueColor = Color(0xFFF5282F0);
  static const cDrawerBackground = Color(0xFFFBFBFB);
  static const cOrangeColor = Color(0xFFFEB97A);

  static const cStatusGreenBg = Color(0xFF90E290);
  static const cStatusGreen = Color(0xFF3BA43B);
  static const cStatusGrayBg = Color(0xFFEDEDED);
  static const cStatusGray = Color(0xFFB5B5B5);
  static const cStatusOrangeBg = Color(0xFFFFE3BA);
  static const cStatusOrange = Color(0xFFA47A3B);

  static MaterialColor get pinkPrimarySwatch => _getSwatchColor(pinkPrimary);

  static MaterialColor get bluePrimarySwatch => _getSwatchColor(bluePrimary);

  static MaterialColor get greenPrimarySwatch => _getSwatchColor(greenPrimary);

  static MaterialColor get orangePrimarySwatch =>
      _getSwatchColor(orangePrimary);

  static MaterialColor _getSwatchColor(Color color) {
    return MaterialColor(color.toARGB32(), <int, Color>{
      50: color.withValues(alpha: 0.1), // Lightest shade
      100: color.withValues(alpha: 0.2),
      200: color.withValues(alpha: 0.3),
      300: color.withValues(alpha: 0.4),
      400: color.withValues(alpha: 0.5),
      500: color, // Normal color
      600: color.withValues(alpha: 0.7),
      700: color.withValues(alpha: 0.8),
      800: color.withValues(alpha: 0.9),
      900: color.withValues(alpha: 1.0), // Darkest shade
    });
  }
}
