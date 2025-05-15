import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:perfect_wedding_planner/index.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  initSystemOverlay();
  initLogger();
  di();
  runApp(const WeddingPlannerApp());
}

void initSystemOverlay() {
  SystemChrome.setSystemUIOverlayStyle(
    SystemUiOverlayStyle(
      statusBarIconBrightness: Brightness.dark,
      statusBarColor: Colors.transparent,
    ),
  );
}
