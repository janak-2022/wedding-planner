import 'dart:io';

import 'package:app_tracking_transparency/app_tracking_transparency.dart';
import 'package:flutter/foundation.dart';
import 'package:logging/logging.dart';

bool get attSupported {
  if (kIsWeb) return false;
  return Platform.isIOS;
}

Future<void> requestAtt() async {
  if (!attSupported) return;
  final logger = Logger('requestAtt');
  try {
    // Hack to initialise the ATT services
    await AppTrackingTransparency.trackingAuthorizationStatus;
    final status = await AppTrackingTransparency.requestTrackingAuthorization();
    switch (status) {
      case TrackingStatus.notDetermined:
        logger.fine('TrackingStatus result: notDetermined');
      case TrackingStatus.authorized:
        logger.fine('TrackingStatus result: authorized');
      case TrackingStatus.restricted:
        logger.fine('TrackingStatus result: restricted');
      case TrackingStatus.denied:
        logger.fine('TrackingStatus result: denied');
      case TrackingStatus.notSupported:
        logger.fine('TrackingStatus result: notSupported');
    }
  } on Object catch (error, st) {
    logger.severe('requestAtt:', error, st);
  }
}
