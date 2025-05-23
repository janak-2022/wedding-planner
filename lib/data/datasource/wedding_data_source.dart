import 'dart:async';

import 'package:perfect_wedding_planner/index.dart';

abstract interface class WeddingDataSource {
  const WeddingDataSource();

  Future<BaseResponse> createWedding(WeddingParams params);
}

class WeddingDataSourceImpl implements WeddingDataSource {
  WeddingDataSourceImpl(this._networkInfo, this._preference, this._retrofitService);

  final NetworkInfo _networkInfo;
  final PreferenceManager _preference;
  final RetrofitService _retrofitService;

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
}
