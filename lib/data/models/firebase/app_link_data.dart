import 'package:flutter/material.dart';

enum AppLinkType {
  none('none'),
  invite('invite');

  final String value;

  const AppLinkType(this.value);
}

@immutable
class AppLinkData {
  final Uri? appLink;
  final AppLinkType segment;
  final String? token;

  const AppLinkData({required this.appLink, required this.segment, this.token});
}
