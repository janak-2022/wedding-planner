import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:perfect_wedding_planner/index.dart';

extension BuildContextExt on BuildContext {
  Language get strings => sl<AppLocalization>().of(this);

  TestStyles get textStyles => TestStyles.of(this);

  Validator get validator => Validator(this);

  T? getExtras<T>() => GoRouter.of(this).state.extra?.cast<T>();

  Map<String, String> getPathParams() {
    return GoRouter.of(this).state.pathParameters;
  }

  String getPathParam(String key) {
    final params = getPathParams();
    return params.containsKey(key) ? params[key] ?? '' : '';
  }
}
