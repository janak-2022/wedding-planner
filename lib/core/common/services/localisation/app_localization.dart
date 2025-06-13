import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:perfect_wedding_planner/index.dart';

class AppLocalization {
  AppLocalization(this.preferences);

  static const supportedLanguages = [
    Language.english,
    Language.french,
    Language.german,
    Language.spanish,
    Language.dutch,
    Language.italian,
    Language.russian,
    Language.french,
  ];

  static const delegate = AppLocalizationsDelegate();

  static const delegates = <LocalizationsDelegate<Object>>[
    GlobalMaterialLocalizations.delegate,
    GlobalWidgetsLocalizations.delegate,
    GlobalCupertinoLocalizations.delegate,
    AppLocalization.delegate,
  ];

  final PreferenceManager preferences;

  Translation of(BuildContext context) {
    final localisation = Localizations.of<Translation>(context, Translation);
    return localisation ?? English();
  }

  Future<bool> setAppLocale(Locale locale) async {
    try {
      await preferences.setLanguage(locale.languageCode);
    } catch (error) {
      return false;
    }
    return true;
  }

  Future<Locale> getAppLocale() async {
    final appLocale = await preferences.getLanguage();
    if (appLocale.isEmpty) {
      return Language.english.locale;
    }
    return Locale(appLocale);
  }

  Future<String> getAppLocaleName() async {
    final appLocale = await getAppLocale();

    final language = Language.values.firstWhere(
      (e) => e.languageCode == appLocale.languageCode,
      orElse: () => Language.english,
    );

    return language.languageName;
  }

  String getSystemLocale() {
    return _checkIfSystemLocaleIsSupportedByApp(Platform.localeName);
  }

  String _checkIfSystemLocaleIsSupportedByApp(String systemLocale) {
    final language = supportedLanguages.firstWhere(
      (e) => e.languageCode == systemLocale,
      orElse: () => Language.english,
    );

    return language.languageCode;
  }
}

class AppLocalizationsDelegate extends LocalizationsDelegate<Translation> {
  const AppLocalizationsDelegate();

  @override
  bool isSupported(Locale locale) {
    return Language.values
        .map((e) => e.languageCode)
        .contains(locale.languageCode);
  }

  @override
  Future<Translation> load(Locale locale) => _load(locale);

  Future<Translation> _load(Locale locale) async {
    switch (locale.languageCode) {
      case 'de':
        return sl<German>();

      /*case 'fr':
        return sl<French>();
      case 'es':
        return sl<Spanish>();
      case 'nl':
        return sl<Dutch>();
      case 'it':
        return sl<Italian>();
      case 'ru':
        return sl<Russian>();*/
      default:
        return sl<English>();
    }
  }

  @override
  bool shouldReload(LocalizationsDelegate<Translation> old) => false;
}
