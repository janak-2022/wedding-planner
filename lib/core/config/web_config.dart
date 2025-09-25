import 'package:flutter/foundation.dart';

class WebConfig {
  // PWA Configuration
  static const String appName = 'Perfect Wedding Planner';
  static const String appShortName = 'Wedding Planner';
  static const String appDescription = 'Your comprehensive wedding planning solution';
  
  // SEO Configuration
  static const String baseUrl = 'https://perfectweddingplanner.com';
  static const String ogImage = '$baseUrl/icons/Icon-512.png';
  
  // Analytics Configuration
  static const String? googleAnalyticsId = kDebugMode ? null : 'GA_MEASUREMENT_ID';
  
  // Feature Flags for Web
  static const bool enableWebNotifications = true;
  static const bool enableWebShare = true;
  static const bool enableOfflineMode = true;
  static const bool enableWebAnalytics = !kDebugMode;
  
  // Performance Configuration
  static const int maxImageSize = 5 * 1024 * 1024; // 5MB
  static const int cacheMaxAge = 24 * 60 * 60; // 24 hours
  
  // UI Configuration
  static const double maxContentWidth = 1200;
  static const double sidebarWidth = 280;
  static const double mobileBreakpoint = 768;
  static const double tabletBreakpoint = 1024;
  
  // File Upload Configuration
  static const List<String> allowedImageTypes = [
    'image/jpeg',
    'image/png',
    'image/gif',
    'image/webp',
  ];
  
  static const List<String> allowedDocumentTypes = [
    'application/pdf',
    'application/msword',
    'application/vnd.openxmlformats-officedocument.wordprocessingml.document',
    'text/plain',
  ];
}