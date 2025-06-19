import 'package:flutter/material.dart';
import 'package:perfect_wedding_planner/index.dart';

enum FirebaseType { none, appLink }

@immutable
class FireBaseData {
  final FirebaseType type;
  final AppLinkData? appLink;

  const FireBaseData({required this.type, this.appLink});
}
