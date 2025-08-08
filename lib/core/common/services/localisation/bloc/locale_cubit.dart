import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:perfect_wedding_planner/index.dart';

class LocaleCubit extends Cubit<Locale> {
  LocaleCubit(this._appLocalization) : super(AppLocalization.language.locale);

  final AppLocalization _appLocalization;

  Future<void> init() async {
    final locale = await _appLocalization.getAppLocale();
    await _appLocalization.setAppLocale(locale);
    emit(locale);
  }

  Future<void> changeLocale(BuildContext context, Language language) async {
    await _appLocalization.setAppLocale(language.locale);
    emit(language.locale);
  }
}
