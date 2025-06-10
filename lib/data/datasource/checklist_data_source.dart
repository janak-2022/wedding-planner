import 'dart:async';

import 'package:perfect_wedding_planner/index.dart';

abstract interface class ChecklistDataSource {
  const ChecklistDataSource();

  Future<BaseResponse> createChecklist(ChecklistParams params);
}

class ChecklistDataSourceImpl implements ChecklistDataSource {
  ChecklistDataSourceImpl(this._networkInfo, this._retrofitService);

  final NetworkInfo _networkInfo;
  final RetrofitService _retrofitService;

  @override
  Future<BaseResponse> createChecklist(ChecklistParams params) async {
    try {
      final response = await request(_networkInfo, () {
        return _retrofitService.createChecklist(params);
      });

      return response;
    } on ApiException {
      rethrow;
    } on NetworkException {
      rethrow;
    }
  }
}
