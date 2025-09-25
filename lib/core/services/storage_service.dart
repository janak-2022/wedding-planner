import 'dart:convert';
import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:perfect_wedding_planner/core/utils/platform_utils.dart';

class StorageService {
  static SharedPreferences? _prefs;
  
  static Future<void> init() async {
    _prefs = await SharedPreferences.getInstance();
  }
  
  static SharedPreferences get _instance {
    if (_prefs == null) {
      throw Exception('StorageService not initialized. Call StorageService.init() first.');
    }
    return _prefs!;
  }
  
  // String operations
  static Future<bool> setString(String key, String value) async {
    try {
      return await _instance.setString(key, value);
    } catch (e) {
      if (kDebugMode) {
        print('Error setting string: $e');
      }
      return false;
    }
  }
  
  static String? getString(String key) {
    try {
      return _instance.getString(key);
    } catch (e) {
      if (kDebugMode) {
        print('Error getting string: $e');
      }
      return null;
    }
  }
  
  // Boolean operations
  static Future<bool> setBool(String key, bool value) async {
    try {
      return await _instance.setBool(key, value);
    } catch (e) {
      if (kDebugMode) {
        print('Error setting bool: $e');
      }
      return false;
    }
  }
  
  static bool? getBool(String key) {
    try {
      return _instance.getBool(key);
    } catch (e) {
      if (kDebugMode) {
        print('Error getting bool: $e');
      }
      return null;
    }
  }
  
  // Integer operations
  static Future<bool> setInt(String key, int value) async {
    try {
      return await _instance.setInt(key, value);
    } catch (e) {
      if (kDebugMode) {
        print('Error setting int: $e');
      }
      return false;
    }
  }
  
  static int? getInt(String key) {
    try {
      return _instance.getInt(key);
    } catch (e) {
      if (kDebugMode) {
        print('Error getting int: $e');
      }
      return null;
    }
  }
  
  // Double operations
  static Future<bool> setDouble(String key, double value) async {
    try {
      return await _instance.setDouble(key, value);
    } catch (e) {
      if (kDebugMode) {
        print('Error setting double: $e');
      }
      return false;
    }
  }
  
  static double? getDouble(String key) {
    try {
      return _instance.getDouble(key);
    } catch (e) {
      if (kDebugMode) {
        print('Error getting double: $e');
      }
      return null;
    }
  }
  
  // Object operations (JSON serialization)
  static Future<bool> setObject(String key, Map<String, dynamic> value) async {
    try {
      final jsonString = json.encode(value);
      return await setString(key, jsonString);
    } catch (e) {
      if (kDebugMode) {
        print('Error setting object: $e');
      }
      return false;
    }
  }
  
  static Map<String, dynamic>? getObject(String key) {
    try {
      final jsonString = getString(key);
      if (jsonString != null) {
        return json.decode(jsonString) as Map<String, dynamic>;
      }
      return null;
    } catch (e) {
      if (kDebugMode) {
        print('Error getting object: $e');
      }
      return null;
    }
  }
  
  // Remove operations
  static Future<bool> remove(String key) async {
    try {
      return await _instance.remove(key);
    } catch (e) {
      if (kDebugMode) {
        print('Error removing key: $e');
      }
      return false;
    }
  }
  
  // Clear all data
  static Future<bool> clear() async {
    try {
      return await _instance.clear();
    } catch (e) {
      if (kDebugMode) {
        print('Error clearing storage: $e');
      }
      return false;
    }
  }
  
  // Check if key exists
  static bool containsKey(String key) {
    try {
      return _instance.containsKey(key);
    } catch (e) {
      if (kDebugMode) {
        print('Error checking key: $e');
      }
      return false;
    }
  }
  
  // Get all keys
  static Set<String> getKeys() {
    try {
      return _instance.getKeys();
    } catch (e) {
      if (kDebugMode) {
        print('Error getting keys: $e');
      }
      return <String>{};
    }
  }
}