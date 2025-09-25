import 'dart:async';
import 'package:flutter/foundation.dart';
import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:perfect_wedding_planner/core/utils/platform_utils.dart';

enum ConnectionStatus {
  online,
  offline,
  unknown,
}

class ConnectivityService {
  static final Connectivity _connectivity = Connectivity();
  static StreamSubscription<List<ConnectivityResult>>? _connectivitySubscription;
  static final StreamController<ConnectionStatus> _statusController = 
      StreamController<ConnectionStatus>.broadcast();
  
  static Stream<ConnectionStatus> get statusStream => _statusController.stream;
  
  static Future<void> init() async {
    // Check initial connectivity
    await _updateConnectionStatus();
    
    // Listen for connectivity changes
    _connectivitySubscription = _connectivity.onConnectivityChanged.listen(
      (List<ConnectivityResult> results) {
        _updateConnectionStatus();
      },
    );
  }
  
  static Future<void> _updateConnectionStatus() async {
    try {
      final List<ConnectivityResult> results = await _connectivity.checkConnectivity();
      
      if (PlatformUtils.isWeb) {
        // Web-specific connectivity handling
        final isOnline = results.any((result) => 
            result != ConnectivityResult.none);
        _statusController.add(isOnline ? ConnectionStatus.online : ConnectionStatus.offline);
      } else {
        // Mobile connectivity handling
        final isOnline = results.any((result) => 
            result == ConnectivityResult.mobile ||
            result == ConnectivityResult.wifi ||
            result == ConnectivityResult.ethernet);
        _statusController.add(isOnline ? ConnectionStatus.online : ConnectionStatus.offline);
      }
    } catch (e) {
      if (kDebugMode) {
        print('Error checking connectivity: $e');
      }
      _statusController.add(ConnectionStatus.unknown);
    }
  }
  
  static Future<ConnectionStatus> getCurrentStatus() async {
    try {
      final List<ConnectivityResult> results = await _connectivity.checkConnectivity();
      
      if (PlatformUtils.isWeb) {
        final isOnline = results.any((result) => 
            result != ConnectivityResult.none);
        return isOnline ? ConnectionStatus.online : ConnectionStatus.offline;
      } else {
        final isOnline = results.any((result) => 
            result == ConnectivityResult.mobile ||
            result == ConnectivityResult.wifi ||
            result == ConnectivityResult.ethernet);
        return isOnline ? ConnectionStatus.online : ConnectionStatus.offline;
      }
    } catch (e) {
      if (kDebugMode) {
        print('Error getting current connectivity status: $e');
      }
      return ConnectionStatus.unknown;
    }
  }
  
  static void dispose() {
    _connectivitySubscription?.cancel();
    _statusController.close();
  }
}