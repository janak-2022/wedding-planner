import 'package:flutter/material.dart';

extension ColorExt on Color {
  Color getColorShade(int index, {int totalShades = 10}) {
    HSLColor hslColor = HSLColor.fromColor(this);
    double lightnessStep = (0.9 - hslColor.lightness) / (totalShades - 1);
    double newLightness = hslColor.lightness + (index - 1) * lightnessStep;
    newLightness = newLightness.clamp(0.0, 1.0);
    return hslColor.withLightness(newLightness).toColor();
  }
}
