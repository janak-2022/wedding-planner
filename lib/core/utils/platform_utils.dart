import 'package:flutter/foundation.dart';

class PlatformUtils {
  static bool get isWeb => kIsWeb;
  static bool get isMobile => !kIsWeb;
  static bool get isDesktop => !kIsWeb && (defaultTargetPlatform == TargetPlatform.windows ||
      defaultTargetPlatform == TargetPlatform.linux ||
      defaultTargetPlatform == TargetPlatform.macOS);
  
  static bool get supportsCamera => !kIsWeb;
  static bool get supportsFileSystem => !kIsWeb;
  static bool get supportsNativeSharing => !kIsWeb;
  
  /// Returns appropriate image picker source based on platform
  static bool get canUseCamera => !kIsWeb;
  static bool get canUseGallery => true; // Web supports file picker
  
  /// Check if platform supports native notifications
  static bool get supportsNativeNotifications => !kIsWeb;
  
  /// Check if platform supports background processing
  static bool get supportsBackgroundProcessing => !kIsWeb;
}