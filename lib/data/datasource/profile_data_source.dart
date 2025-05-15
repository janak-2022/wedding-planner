import 'dart:async';

import 'package:perfect_wedding_planner/index.dart';

abstract interface class ProfileDataSource {
  const ProfileDataSource();

  Future<bool> logout();

  Future<UserProfile> getProfile(String? param);
}

class ProfileDataSourceImpl implements ProfileDataSource {
  ProfileDataSourceImpl(
    this._networkInfo,
    this._preference,
    this._retrofitService,
  );

  final NetworkInfo _networkInfo;
  final PreferenceManager _preference;
  final RetrofitService _retrofitService;

  @override
  Future<UserProfile> getProfile(String? param) async {
    try {
      final token = await _preference.getFCMToken();

      final response = await request<UserProfile>(_networkInfo, () {
        return _retrofitService.getProfile(token.token);
      });

      if (response.data != null) {
        unawaited(_preference.setUserProfile(response.data!));
        unawaited(_preference.setFCMToken(token.copyWith(synced: true)));

        return response.data!;
      }

      throw ApiException(
        message: response.message,
        statusCode: response.status,
      );
    } on ApiException {
      rethrow;
    } on NetworkException {
      rethrow;
    }
  }

  @override
  Future<bool> logout() async {
    try {
      await _preference.clearAll();
      return true;
    } on CacheException {
      rethrow;
    } on ApiException {
      rethrow;
    } on NetworkException {
      rethrow;
    }
  }
}
