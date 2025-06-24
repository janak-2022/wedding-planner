import 'dart:convert';

import 'package:perfect_wedding_planner/index.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// SharedPreferences wrapper around basic key-values
class PreferenceManager {
  /// generate instance for PreferenceManager which takes instance of
  /// SharedPreferences
  PreferenceManager(this._preferences);

  static const String _prefTypeBool = 'bool';
  static const String _prefTypeStringList = 'string_list';
  static const String _prefTypeInteger = 'int';
  static const String _prefTypeDouble = 'double';
  static const String _prefTypeString = 'string';

  static const String _prefIntroduction = 'introduction';
  static const String _prefLanguage = 'language';
  static const String _prefCurrency = 'currency';
  static const String _prefUser = 'user';
  static const String _prefToken = 'token';
  static const String _prefFCMToken = 'fcm-token';
  static const String _prefGuestRecentSearch = 'guest-recent-search';
  static const String _prefChecklistRecentSearch = 'checklist-recent-search';
  static const String _prefBudgetRecentSearch = 'budget-recent-search';
  static const String _prefGuestTutorial = 'guest-tutorial';
  static const String _prefCheckListTutorial = 'checklist-tutorial';
  static const String _prefBudgetTutorial = 'budget-tutorial';
  static const String _prefSupplierTutorial = 'supplier-tutorial';
  static const String _prefLoginParams = 'login-params';

  final SharedPreferencesAsync _preferences;

  Future<void> _setPref(String key, dynamic value, String type) async {
    switch (type) {
      case _prefTypeBool:
        return _preferences.setBool(key, value as bool);
      case _prefTypeInteger:
        return _preferences.setInt(key, value as int);
      case _prefTypeDouble:
        return _preferences.setDouble(key, value as double);
      case _prefTypeString:
        return _preferences.setString(key, value as String);
      case _prefTypeStringList:
        return _preferences.setStringList(key, value as List<String>);
    }
  }

  // ignore: unused_element
  Future<bool> _getBoolPref(String key, {bool defValue = false}) async {
    return await _preferences.getBool(key) ?? defValue;
  }

  // ignore: unused_element
  Future<int> _getIntPref(String key, {int defValue = 0}) async {
    return await _preferences.getInt(key) ?? defValue;
  }

  // ignore: unused_element
  Future<double> _getDoublePref(String key, {double defValue = 0}) async {
    return await _preferences.getDouble(key) ?? defValue;
  }

  Future<String> _getStringPref(String key, {String defValue = ''}) async {
    return await _preferences.getString(key) ?? defValue;
  }

  // ignore: unused_element
  Future<List<String>> _getStringListPref(
    String key, {
    List<String> defValue = const <String>[],
  }) async {
    return await _preferences.getStringList(key) ?? defValue;
  }

  Future<void> _removePreference(String key) async {
    return _preferences.remove(key);
  }

  /// Sets the introduction for the App
  Future<void> setIntroduction(bool value) async {
    return _setPref(_prefIntroduction, value, _prefTypeBool);
  }

  Future<bool> getIntroduction({bool defValue = false}) async {
    return _getBoolPref(_prefIntroduction, defValue: defValue);
  }

  /// Sets the language for the App
  Future<void> setLanguage(String languageCode) async {
    return _setPref(_prefLanguage, languageCode, _prefTypeString);
  }

  /// Returns current language of the app
  Future<String> getLanguage() async {
    return _getStringPref(_prefLanguage);
  }

  /// Sets the currency for the App
  Future<void> setCurrency(String currencyCode) async {
    return _setPref(_prefCurrency, currencyCode, _prefTypeString);
  }

  Future<String> getCurrency() async {
    return _getStringPref(_prefCurrency);
  }

  Future<void> setLoginParams(LoginParams data) async {
    if (data.rememberMe) {
      return await _setPref(_prefLoginParams, jsonEncode(data.toJson()), _prefTypeString);
    }
    return await _removePreference(_prefLoginParams);
  }

  Future<LoginParams> getLoginParams() {
    return _getStringPref(_prefLoginParams).then((value) {
      if (value.isNotEmpty) {
        return LoginParams.fromJson(jsonDecode(value) as Map<String, dynamic>);
      }
      return LoginParams(password: '');
    });
  }

  Future<void> setUserProfile(UserProfile data) async {
    return _setPref(_prefUser, jsonEncode(data.toJson()), _prefTypeString);
  }

  Future<UserProfile?> getUserProfile() async {
    return _getStringPref(_prefUser).then((value) {
      if (value.isNotEmpty) {
        return UserProfile.fromJson(jsonDecode(value) as Map<String, dynamic>);
      }
      return null;
    });
  }

  Future<Wedding?> getWedding() async {
    final profile = await getUserProfile();
    if (profile != null && profile.wedding != null) {
      return profile.wedding!;
    }
    return null;
  }

  Future<String> getToken() async {
    return _getStringPref(_prefToken);
  }

  Future<void> setToken(String token) {
    return _setPref(_prefToken, token, _prefTypeString);
  }

  Future<FirebaseToken> getFCMToken() async {
    final data = await _getStringPref(_prefFCMToken);

    if (data.isNotEmpty) {
      return FirebaseToken.fromJson(jsonDecode(data) as Map<String, dynamic>);
    }

    return FirebaseToken();
  }

  Future<void> setFCMToken(FirebaseToken token) async {
    final data = await getFCMToken();

    if (!data.synced || data.token != token.token) {
      return _setPref(
        _prefFCMToken,
        jsonEncode(token.toJson()),
        _prefTypeString,
      );
    }
  }

  Future<InitialData> isAuthenticated() async {
    try {
      final token = await getToken();
      if (token.isNotEmpty) return InitialData.authenticated();

      return InitialData(
        isIntroCompleted: await getIntroduction(),
        isCurrencyUpdated: (await getCurrency()).isNotEmpty,
      );
    } catch (error) {
      throw CacheException(message: error.toString());
    }
  }

  Future<List<String>> addGuestRecentSearch(String item) async {
    final searches = await _getStringListPref(_prefGuestRecentSearch);
    final filtered = searches.where((e) => e != item).toList();
    final items = [...filtered.skip(filtered.length >= 4 ? 1 : 0), item];
    _setPref(_prefGuestRecentSearch, items, _prefTypeStringList);
    return items;
  }

  Future<List<String>> getGuestRecentSearch() async {
    final items = await _getStringListPref(_prefGuestRecentSearch);
    return items;
  }

  Future<List<String>> addChecklistRecentSearch(String item) async {
    final searches = await _getStringListPref(_prefChecklistRecentSearch);
    final filtered = searches.where((e) => e != item).toList();
    final items = [...filtered.skip(filtered.length >= 4 ? 1 : 0), item];
    _setPref(_prefChecklistRecentSearch, items, _prefTypeStringList);
    return items;
  }

  Future<List<String>> getChecklistRecentSearch() async {
    final items = await _getStringListPref(_prefChecklistRecentSearch);
    return items;
  }

  Future<List<String>> addBudgetRecentSearch(String item) async {
    final searches = await _getStringListPref(_prefBudgetRecentSearch);
    final filtered = searches.where((e) => e != item).toList();
    final items = [...filtered.skip(filtered.length >= 4 ? 1 : 0), item];
    _setPref(_prefBudgetRecentSearch, items, _prefTypeStringList);
    return items;
  }

  Future<List<String>> getBudgetRecentSearch() async {
    final items = await _getStringListPref(_prefBudgetRecentSearch);
    return items;
  }

  Future<void> setTutorialCompleted(TutorialTag tag, bool value) async {
    final key = _getTutorialPrefKey(tag);
    await _setPref(key, value, _prefTypeBool);
  }

  Future<bool> isTutorialCompleted(TutorialTag tag) async {
    final key = _getTutorialPrefKey(tag);
    return await _getBoolPref(key);
  }

  String _getTutorialPrefKey(TutorialTag tag) {
    switch (tag) {
      case TutorialTag.guests:
        return _prefGuestTutorial;
      case TutorialTag.checklist:
        return _prefCheckListTutorial;
      case TutorialTag.budget:
        return _prefBudgetTutorial;
      case TutorialTag.supplier:
        return _prefSupplierTutorial;
    }
  }

  Future<void> logout() async {
    try {
      final language = await getLanguage();
      final currency = await getCurrency();
      final params = await getLoginParams();

      await clearAll();

      await setIntroduction(true);
      await setLanguage(language);
      await setCurrency(currency);
      await setLoginParams(params);
    } catch (error) {
      throw CacheException(message: error.toString());
    }
  }

  Future<void> clearAll() async {
    try {
      return await _preferences.clear();
    } catch (error) {
      throw CacheException(message: error.toString());
    }
  }
}
