import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:perfect_wedding_planner/index.dart';
import 'package:perfect_wedding_planner/index.dart';

class AppLocalization {
  AppLocalization(this.preferences);

  static const localeCodeEn = 'en';
  static const localeCodeEs = 'es';

  static const localeNameEn = 'English';
  static const localeNameEs = 'Spanish';

  static const localeEn = Locale(localeCodeEn);
  static const localeEs = Locale(localeCodeEs);

  static const supportedLocales = <Locale>[localeEn, localeEs];

  static const languageCodes = <String>[localeCodeEn, localeCodeEs];

  static const supportedLocaleNames = <String>[localeNameEn, localeNameEs];

  static const delegate = AppLocalizationsDelegate();

  static const delegates = <LocalizationsDelegate<Object>>[
    GlobalMaterialLocalizations.delegate,
    GlobalWidgetsLocalizations.delegate,
    GlobalCupertinoLocalizations.delegate,
    AppLocalization.delegate,
  ];

  final PreferenceManager preferences;

  Language of(BuildContext context) {
    final localisation = Localizations.of<Language>(context, Language);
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
    final currentAppLocale = await preferences.getLanguage();
    return Locale(currentAppLocale);
  }

  Future<String> getAppLocaleName() async {
    final appLocale = await getAppLocale();
    final name = supportedLocaleNames.firstWhere(
      (element) => element.toLowerCase().startsWith(appLocale.languageCode),
    );
    return name;
  }

  String getSystemLocale() {
    final systemLocale = Platform.localeName;
    final validatedSystemLocale = _checkIfSystemLocaleIsSupportedByApp(
      systemLocale,
    );
    return validatedSystemLocale;
  }

  String _checkIfSystemLocaleIsSupportedByApp(String systemLocale) {
    final appSupportedLocaleThatMatchesSystem = supportedLocales.firstWhere(
      (element) => systemLocale == element.languageCode,
    );
    return appSupportedLocaleThatMatchesSystem.languageCode;
  }

  Future<void> clearLocale() async {
    await preferences.clearLanguage();
  }
}

class AppLocalizationsDelegate extends LocalizationsDelegate<Language> {
  const AppLocalizationsDelegate();

  @override
  bool isSupported(Locale locale) {
    final result = AppLocalization.languageCodes.contains(locale.languageCode);
    return result;
  }

  @override
  Future<Language> load(Locale locale) => _load(locale);

  Future<Language> _load(Locale locale) async {
    switch (locale.languageCode) {
      case AppLocalization.localeCodeEn:
        return sl<English>();
      default:
        return sl<German>();
    }
  }

  @override
  bool shouldReload(LocalizationsDelegate<Language> old) => false;
}
