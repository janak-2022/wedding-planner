import 'dart:async';

import 'package:perfect_wedding_planner/index.dart';

abstract interface class WeddingDataSource {
  const WeddingDataSource();

  Future<List<WeddingQuestion>> getWeddingQuestions();

  Future<GenericResponse<Wedding>> getWeddingDetails();

  Future<BaseResponse> createWedding(WeddingParams params);

  Future<BaseResponse> updateWedding(WeddingParams params);

  Future<List<WeddingUsers>> getWeddingUsers();
}

class WeddingDataSourceImpl implements WeddingDataSource {
  WeddingDataSourceImpl(this._networkInfo, this._preference, this._apis);

  final NetworkInfo _networkInfo;
  final PreferenceManager _preference;
  final WeddingService _apis;

  @override
  Future<List<WeddingQuestion>> getWeddingQuestions() async {
    try {
      final response = await request(_networkInfo, () {
        return _apis.getQuestions();
      });

      return response.data ?? [];
    } on ApiException {
      rethrow;
    } on NetworkException {
      rethrow;
    }
  }

  @override
  Future<GenericResponse<Wedding>> getWeddingDetails() async {
    try {
      final response = await request(_networkInfo, () {
        return _apis.getWeddingDetails();
      });

      final data = await _preference.getUserProfile();

      if (data != null) {
        await _preference.setUserProfile(data.copyWith(wedding: response.data));
      }

      return response;
    } on ApiException {
      rethrow;
    } on NetworkException {
      rethrow;
    }
  }

  @override
  Future<BaseResponse> createWedding(WeddingParams params) async {
    try {
      final response = await request(_networkInfo, () {
        return _apis.createWedding(params);
      });

      final data = await _preference.getUserProfile();

      if (data != null) {
        await _preference.setUserProfile(
          data.copyWith(
            weddingCreated: true,
            wedding: Wedding(id: response.data?.id ?? ''),
          ),
        );

        await getWeddingDetails();
      }

      return BaseResponse(status: response.status, message: response.message);
    } on ApiException {
      rethrow;
    } on NetworkException {
      rethrow;
    }
  }

  @override
  Future<BaseResponse> updateWedding(WeddingParams params) async {
    try {
      final response = await request(_networkInfo, () {
        return _apis.updateWedding(params);
      });

      await getWeddingDetails();

      return response;
    } on ApiException {
      rethrow;
    } on NetworkException {
      rethrow;
    }
  }

  @override
  Future<List<WeddingUsers>> getWeddingUsers() async {
    try {
      final response = await request(_networkInfo, () {
        return _apis.getWeddingUsers();
      });

      return response.data ?? [];
    } on ApiException {
      rethrow;
    } on NetworkException {
      rethrow;
    }
  }
}
