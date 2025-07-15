import 'dart:ui';

import 'package:perfect_wedding_planner/index.dart';

enum Language {
  english(
    languageName: 'English',
    languageCode: 'en',
    countryCode: 'US',
  ), // USD
  french(languageName: 'French', languageCode: 'fr', countryCode: 'FR'), // EUR
  german(languageName: 'German', languageCode: 'de', countryCode: 'DE'), // EUR
  spanish(
    languageName: 'Spanish',
    languageCode: 'es',
    countryCode: 'ES',
  ), // EUR
  dutch(languageName: 'Dutch', languageCode: 'nl', countryCode: 'NL'), // EUR
  italian(
    languageName: 'Italian',
    languageCode: 'it',
    countryCode: 'IT',
  ), // EUR
  russian(
    languageName: 'Russian',
    languageCode: 'ru',
    countryCode: 'RU',
  ); // RUB

  final String languageName;
  final String languageCode;
  final String countryCode;

  const Language({
    required this.languageName,
    required this.languageCode,
    required this.countryCode,
  });

  String get key => name;

  Locale get locale => Locale(languageCode);

  String get flag {
    if (countryCode.length != 2) return '🏳️';

    final upperCode = countryCode.toUpperCase();

    final int first = upperCode.codeUnitAt(0) - 0x41 + 0x1F1E6;
    final int second = upperCode.codeUnitAt(1) - 0x41 + 0x1F1E6;

    return String.fromCharCode(first) + String.fromCharCode(second);
  }

  static Language fromKey(String key) {
    try {
      return Language.values.firstWhere((e) => e.languageCode == key);
    } catch (_) {
      return Language.english;
    }
  }
}

class LanguageAndCurrency {
  const LanguageAndCurrency({required this.language, required this.currency});

  final Language language;
  final Currency currency;
}
