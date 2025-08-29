import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:perfect_wedding_planner/index.dart';

Future<void> main() async {
  runZonedGuarded(() async {
    WidgetsFlutterBinding.ensureInitialized();
    initSystemOverlay();
    initLogger();
    await requestAtt();
    di();
    // Home widget init (iOS/Android)
    await sl<HomeWidgetService>().init();
    await FirebaseHelper.instance.initialize();
    runApp(const WeddingPlannerApp());
  }, (error, stack) => FirebaseHelper.instance.recordError(error, stack));
}

void initSystemOverlay() {
  SystemChrome.setSystemUIOverlayStyle(
    SystemUiOverlayStyle(
      statusBarIconBrightness: Brightness.dark,
      statusBarColor: Colors.transparent,
    ),
  );
}
