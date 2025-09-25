import 'package:flutter/foundation.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:perfect_wedding_planner/core/utils/platform_utils.dart';

class UrlLauncherService {
  /// Launch URL with platform-specific handling
  static Future<bool> launchURL(String url) async {
    try {
      final uri = Uri.parse(url);
      
      if (PlatformUtils.isWeb) {
        // Web-specific launch mode
        return await launchUrl(
          uri,
          mode: LaunchMode.platformDefault,
          webOnlyWindowName: '_blank',
        );
      } else {
        // Mobile launch
        return await launchUrl(
          uri,
          mode: LaunchMode.externalApplication,
        );
      }
    } catch (e) {
      if (kDebugMode) {
        print('Error launching URL: $e');
      }
      return false;
    }
  }
  
  /// Launch email with platform-specific handling
  static Future<bool> launchEmail(String email, {String? subject, String? body}) async {
    try {
      String emailUrl = 'mailto:$email';
      
      final params = <String>[];
      if (subject != null) {
        params.add('subject=${Uri.encodeComponent(subject)}');
      }
      if (body != null) {
        params.add('body=${Uri.encodeComponent(body)}');
      }
      
      if (params.isNotEmpty) {
        emailUrl += '?${params.join('&')}';
      }
      
      return await launchURL(emailUrl);
    } catch (e) {
      if (kDebugMode) {
        print('Error launching email: $e');
      }
      return false;
    }
  }
  
  /// Launch phone dialer with platform-specific handling
  static Future<bool> launchPhone(String phoneNumber) async {
    try {
      if (PlatformUtils.isWeb) {
        // Web browsers can't directly dial, but can open tel: links
        return await launchURL('tel:$phoneNumber');
      } else {
        // Mobile can directly dial
        return await launchURL('tel:$phoneNumber');
      }
    } catch (e) {
      if (kDebugMode) {
        print('Error launching phone: $e');
      }
      return false;
    }
  }
  
  /// Launch SMS with platform-specific handling
  static Future<bool> launchSMS(String phoneNumber, {String? message}) async {
    try {
      if (PlatformUtils.isWeb) {
        // Web browsers have limited SMS support
        return await launchURL('sms:$phoneNumber');
      } else {
        String smsUrl = 'sms:$phoneNumber';
        if (message != null) {
          smsUrl += '?body=${Uri.encodeComponent(message)}';
        }
        return await launchURL(smsUrl);
      }
    } catch (e) {
      if (kDebugMode) {
        print('Error launching SMS: $e');
      }
      return false;
    }
  }
  
  /// Check if URL can be launched
  static Future<bool> canLaunchURL(String url) async {
    try {
      final uri = Uri.parse(url);
      return await canLaunchUrl(uri);
    } catch (e) {
      if (kDebugMode) {
        print('Error checking if URL can be launched: $e');
      }
      return false;
    }
  }
}