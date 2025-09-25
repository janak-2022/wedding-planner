import 'package:flutter/foundation.dart';
import 'package:perfect_wedding_planner/core/utils/platform_utils.dart';

// Web-only import
import 'dart:html' as html if (dart.library.html) 'dart:html';

class WebNotifications {
  static bool _permissionGranted = false;
  
  static Future<bool> requestPermission() async {
    if (!PlatformUtils.isWeb) return false;
    
    try {
      if (kIsWeb) {
        final permission = await html.Notification.requestPermission();
        _permissionGranted = permission == 'granted';
        return _permissionGranted;
      }
    } catch (e) {
      if (kDebugMode) {
        print('Error requesting notification permission: $e');
      }
    }
    
    return false;
  }
  
  static Future<void> showNotification({
    required String title,
    String? body,
    String? icon,
    String? tag,
  }) async {
    if (!PlatformUtils.isWeb || !_permissionGranted) return;
    
    try {
      if (kIsWeb) {
        html.Notification(
          title,
          body: body,
          icon: icon ?? '/icons/Icon-192.png',
          tag: tag,
        );
      }
    } catch (e) {
      if (kDebugMode) {
        print('Error showing notification: $e');
      }
    }
  }
  
  static bool get isSupported {
    if (!PlatformUtils.isWeb) return false;
    
    try {
      if (kIsWeb) {
        return html.Notification.supported;
      }
    } catch (e) {
      if (kDebugMode) {
        print('Error checking notification support: $e');
      }
    }
    
    return false;
  }
  
  static String get permission {
    if (!PlatformUtils.isWeb) return 'denied';
    
    try {
      if (kIsWeb) {
        return html.Notification.permission;
      }
    } catch (e) {
      if (kDebugMode) {
        print('Error getting notification permission: $e');
      }
    }
    
    return 'denied';
  }
}