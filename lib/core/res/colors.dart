import 'package:flutter/material.dart';

class AppColors {
  static const Color cPrimary = Color(0xFF00263E);

  static MaterialColor primarySwatch = MaterialColor(
    cPrimary.toARGB32(),
    <int, Color>{
      50: cPrimary.withValues(alpha: 0.1), // Lightest shade
      100: cPrimary.withValues(alpha: 0.2),
      200: cPrimary.withValues(alpha: 0.3),
      300: cPrimary.withValues(alpha: 0.4),
      400: cPrimary.withValues(alpha: 0.5),
      500: cPrimary, // Normal color
      600: cPrimary.withValues(alpha: 0.7),
      700: cPrimary.withValues(alpha: 0.8),
      800: cPrimary.withValues(alpha: 0.9),
      900: cPrimary.withValues(alpha: 1.0), // Darkest shade
    },
  );
}
