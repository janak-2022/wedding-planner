import 'package:flutter/foundation.dart';
import 'package:perfect_wedding_planner/core/utils/platform_utils.dart';

class WebAnalytics {
  static bool _initialized = false;
  
  static void init() {
    if (!PlatformUtils.isWeb || _initialized) return;
    
    _initialized = true;
    
    if (kDebugMode) {
      print('Analytics initialized for web');
    }
  }
  
  static void trackEvent(String eventName, {Map<String, dynamic>? parameters}) {
    if (!PlatformUtils.isWeb || !_initialized) return;
    
    if (kDebugMode) {
      print('Analytics Event: $eventName, Parameters: $parameters');
    }
    
    // Implement your analytics tracking here
    // Example: Google Analytics, Firebase Analytics, etc.
  }
  
  static void trackPageView(String pageName) {
    if (!PlatformUtils.isWeb || !_initialized) return;
    
    if (kDebugMode) {
      print('Analytics Page View: $pageName');
    }
    
    // Implement page view tracking here
  }
  
  static void trackUserAction(String action, {String? category, String? label}) {
    if (!PlatformUtils.isWeb || !_initialized) return;
    
    trackEvent('user_action', parameters: {
      'action': action,
      if (category != null) 'category': category,
      if (label != null) 'label': label,
    });
  }
  
  static void trackError(String error, {String? context}) {
    if (!PlatformUtils.isWeb || !_initialized) return;
    
    trackEvent('error', parameters: {
      'error': error,
      if (context != null) 'context': context,
    });
  }
}