import 'dart:async';

import 'package:perfect_wedding_planner/index.dart';

abstract interface class ProfileDataSource {
  const ProfileDataSource();

  Future<bool> logout();

  Future<UserProfile> getProfile();

  Future<UserProfile> getLocalProfile();

  Future<UserProfile> updateProfile(ProfileParams params);

  Future<bool> deleteAccount();
}

class ProfileDataSourceImpl implements ProfileDataSource {
  ProfileDataSourceImpl(
    this._networkInfo,
    this._preference,
    this._apis,
  );

  final NetworkInfo _networkInfo;
  final PreferenceManager _preference;
  final AuthService _apis;

  @override
  Future<UserProfile> getLocalProfile() async {
    try {
      final data = await _preference.getUserProfile();

      if (data != null) {
        return data;
      }

      throw CacheException(message: '');
    } on CacheException {
      rethrow;
    }
  }

  @override
  Future<UserProfile> getProfile() async {
    try {
      final token = await _preference.getFCMToken();

      final response = await request<GenericResponse<UserProfile>>(
        _networkInfo,
        () => _apis.getProfile(),
      );

      if (response.data != null) {
        await _preference.setCurrency(response.data?.currency ?? '');
        await _preference.setLanguage(response.data?.language ?? '');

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
      await request(_networkInfo, () => _apis.logout());
      await _preference.logout();
      return true;
    } on CacheException {
      rethrow;
    } on ApiException {
      rethrow;
    } on NetworkException {
      rethrow;
    }
  }

  @override
  Future<UserProfile> updateProfile(ProfileParams params) async {
    try {
      final response = await request<BaseResponse>(
        _networkInfo,
        () => _apis.updateProfile(params),
      ).then((_) async => await getProfile());

      return response;
    } on ApiException {
      rethrow;
    } on NetworkException {
      rethrow;
    }
  }

  @override
  Future<bool> deleteAccount() async {
    try {
      await request(_networkInfo, () => _apis.deleteAccount());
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
