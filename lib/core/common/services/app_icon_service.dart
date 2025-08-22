import 'dart:io';

import 'package:flutter/services.dart';
import 'package:flutter_dynamic_icon_plus/flutter_dynamic_icon_plus.dart';
import 'package:perfect_wedding_planner/index.dart';

class AppIconService {
  AppIconService._internal();

  static final AppIconService instance = AppIconService._internal();

  static const _channel = MethodChannel("dynamic_icon_channel");

  Future<IconType> getCurrentIcon() async {
    try {
      if (Platform.isIOS) {
        final icon = await FlutterDynamicIconPlus.alternateIconName;
        if (icon != null) {
          return IconType.fromName(icon);
        }
      } else if (Platform.isAndroid) {
        final icon = await _channel.invokeMethod<String>("getCurrentIcon");
        if (icon != null) {
          return IconType.fromName(icon);
        }
      }
      return IconType.green;
    } catch (e, st) {
      logger.fine("Failed to load current icon: $e\n$st");
      return IconType.green;
    }
  }

  Future<void> changeIcon(String? iconName) async {
    try {
      if (Platform.isAndroid) {
        await _channel.invokeMethod("changeIcon", {"iconName": iconName});
      } else if (Platform.isIOS) {
        if (await FlutterDynamicIconPlus.supportsAlternateIcons) {
          await FlutterDynamicIconPlus.setAlternateIconName(iconName: iconName);
        }
      }
      logger.fine("Current icon: ${await getCurrentIcon()}");
    } catch (e, st) {
      logger.fine("Failed to change app icon: $e\n$st");
    }
  }
}
