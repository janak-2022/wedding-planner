import 'package:flutter/material.dart';

extension ColorExt on Color {
  Color getColorShade(int index, {int totalShades = 10}) {
    HSLColor hslColor = HSLColor.fromColor(this);
    if (totalShades <= 1) return this;
    double lightnessStep = (0.9 - hslColor.lightness) / (totalShades - 1);
    double newLightness = hslColor.lightness + (index - 1) * lightnessStep;
    newLightness = newLightness.clamp(0.0, 1.0);
    return hslColor.withLightness(newLightness).toColor();
  }

  String toHex() {
    final r = (this.r * 255.0).round() & 0xff;
    final g = (this.g * 255.0).round() & 0xff;
    final b = (this.b * 255.0).round() & 0xff;

    return '#${r.toRadixString(16).padLeft(2, '0')}'
            '${g.toRadixString(16).padLeft(2, '0')}'
            '${b.toRadixString(16).padLeft(2, '0')}'
        .toUpperCase();
  }
}
