import 'dart:convert';

import 'package:perfect_wedding_planner/index.dart';

abstract interface class GuestDataSource {
  const GuestDataSource();

  Future<GenericResponse<Guest>> createGuest(Guest params);
}

class GuestDataSourceImpl implements GuestDataSource {
  GuestDataSourceImpl(
    this._networkInfo,
    this._preference,
    this._retrofitService,
  );

  final NetworkInfo _networkInfo;
  final PreferenceManager _preference;
  final RetrofitService _retrofitService;

  @override
  Future<GenericResponse<Guest>> createGuest(Guest params) async {
    try {
      final wId = (await _preference.getWedding())?.id;

      logger.fine(params.toJson().toString());

      final response = await request(_networkInfo, () {
        return _retrofitService.createGuest(wId ?? '', params);
      });

      return response.copyWith(data: params);
    } on ApiException {
      rethrow;
    } on NetworkException {
      rethrow;
    }
  }
}
