import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:perfect_wedding_planner/index.dart';

part 'locale_cubit.freezed.dart';

part 'locale_state.dart';

class LocaleCubit extends Cubit<LocaleState> {
  LocaleCubit(this._appLocalization) : super(const LocaleState.initial());

  final AppLocalization _appLocalization;

  Locale get locale {
    return state is _Changed
        ? (state as _Changed).locale
        : Language.english.locale;
  }

  Future<void> init() async {
    final locale = await _appLocalization.getAppLocale();
    await _appLocalization.setAppLocale(locale);
    emit(LocaleState.changed(locale));
  }

  Future<void> changeLocale(BuildContext context, Language language) async {
    final locale = await _appLocalization.getAppLocale();
    if (locale.languageCode != language.languageCode) {
      await _appLocalization.setAppLocale(language.locale);
      emit(LocaleState.changed(language.locale));
    }
  }
}
