import 'dart:async';

import 'package:perfect_wedding_planner/index.dart';

abstract interface class WeddingDataSource {
  const WeddingDataSource();

  Future<GenericResponse<Wedding>> getWeddingDetails();

  Future<BaseResponse> createWedding(WeddingParams params);

  Future<BaseResponse> updateWedding(WeddingParams params);

  Future<List<WeddingUsers>> getWeddingUsers();
}

class WeddingDataSourceImpl implements WeddingDataSource {
  WeddingDataSourceImpl(this._networkInfo, this._preference, this._retrofitService);

  final NetworkInfo _networkInfo;
  final PreferenceManager _preference;
  final RetrofitService _retrofitService;

  @override
  Future<GenericResponse<Wedding>> getWeddingDetails() async {
    try {
      final response = await request(_networkInfo, () {
        return _retrofitService.getWeddingDetails();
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
      final response = await request<BaseResponse>(_networkInfo, () {
        return _retrofitService.createWedding(params);
      });

      final data = await _preference.getUserProfile();
      if (data != null) {
        await _preference.setUserProfile(data.copyWith(weddingCreated: true));
      }

      return response;
    } on ApiException {
      rethrow;
    } on NetworkException {
      rethrow;
    }
  }

  @override
  Future<BaseResponse> updateWedding(WeddingParams params) async {
    try {
      final response = await request<BaseResponse>(_networkInfo, () {
        return _retrofitService.updateWedding(params);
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
        return _retrofitService.getWeddingUsers();
      });

      return response.data ?? [];
    } on ApiException {
      rethrow;
    } on NetworkException {
      rethrow;
    }
  }
}
