import 'dart:ui';

enum Language {
  english(languageName: 'English', languageCode: 'en'),
  french(languageName: 'French', languageCode: 'fr'),
  german(languageName: 'German', languageCode: 'de'),
  spanish(languageName: 'Spanish', languageCode: 'es'),
  dutch(languageName: 'Dutch', languageCode: 'nl'),
  italian(languageName: 'Italian', languageCode: 'it'),
  russian(languageName: 'Russian', languageCode: 'ru');

  final String languageName;
  final String languageCode;

  const Language({required this.languageName, required this.languageCode});

  String get key => name;

  Locale get locale => Locale(languageCode);

  static Language fromKey(String key) {
    try {
      return Language.values.firstWhere((e) => e.name == key);
    } catch (_) {
      return Language.english;
    }
  }
}

class LanguageAndCurrency {
  const LanguageAndCurrency({required this.language, required this.currency});

  final Language language;
  final String currency;
}
