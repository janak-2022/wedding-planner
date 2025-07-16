import 'dart:math';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:perfect_wedding_planner/index.dart';

extension BuildContextExt on BuildContext {
  ThemeCubit get themeCubit => read<ThemeCubit>();

  Translation get strings => sl<AppLocalization>().of(this);

  TestStyles get textStyles => TestStyles.of(this);

  Validator get validator => Validator(this);

  T? getExtras<T>() => GoRouter.of(this).state.extra?.cast<T>();

  String get routeName => GoRouter.of(this).state.name ?? '';

  Map<String, String> getPathParams() {
    return GoRouter.of(this).state.pathParameters;
  }

  String getPathParam(String key) {
    final params = getPathParams();
    return params.containsKey(key) ? params[key] ?? '' : '';
  }

  Map<String, String> getQueryParams() {
    return GoRouter.of(this).state.uri.queryParameters;
  }

  String getQueryParam(String key) {
    final params = getQueryParams();
    return params.containsKey(key) ? params[key] ?? '' : '';
  }

  String formatAmountByLocale(num amount) {
    final locale = this.read<LocaleCubit>().state.countryCode;
    final formatter = NumberFormat.decimalPattern(locale);
    return formatter.format(amount);
  }

  String formatAmountWithSymbolAtEnd(num amount, {String? symbol}) {
    final locale = this.read<LocaleCubit>().state.countryCode;

    final formatter = NumberFormat.currency(
      locale: locale,
      symbol: symbol ?? '',
      decimalDigits: 0,
      customPattern: '#,##0.00¤',
    );

    return formatter.format(amount);
  }

  String formatAmountWithSymbolAtStart(num amount, {String? symbol}) {
    final locale = this.read<LocaleCubit>().state.countryCode;

    final formatter = NumberFormat.currency(
      locale: locale,
      symbol: symbol ?? '',
      decimalDigits: 0,
      customPattern: '¤#,##0.00',
    );

    return formatter.format(amount);
  }

  bool get isTablet {
    final shortestSide = MediaQuery.of(this).size.shortestSide;
    return shortestSide >= 600;
  }
}
