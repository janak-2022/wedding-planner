import 'package:firebase_analytics/firebase_analytics.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_crashlytics/firebase_crashlytics.dart';
import 'package:flutter/foundation.dart';
import 'package:perfect_wedding_planner/index.dart';

class FirebaseHelper {
  FirebaseHelper._privateConstructor();

  static final FirebaseHelper _instance = FirebaseHelper._privateConstructor();

  static FirebaseHelper get instance => _instance;

  Future<void> initialize() async {
    try {
      await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);

      logger.severe('Firebase.initializeApp');
    } catch (error) {
      logger.severe('Firebase.initializeApp', error);
    }

    initializeCarshlytics();
  }

  static FirebaseAnalytics analytics = FirebaseAnalytics.instance;

  FirebaseAnalyticsObserver get analyticsObserver =>
      FirebaseAnalyticsObserver(analytics: analytics);

  Future<void> recordError(Object error, StackTrace stack) async {
    return await FirebaseCrashlytics.instance.recordError(error, stack, fatal: true);
  }

  void initializeCarshlytics() {
    FlutterError.onError = FirebaseCrashlytics.instance.recordFlutterError;

    PlatformDispatcher.instance.onError = (error, stack) {
      FirebaseCrashlytics.instance.recordError(error, stack);
      return true;
    };
  }
}
