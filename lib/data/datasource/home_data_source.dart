import 'dart:async';

import 'package:perfect_wedding_planner/index.dart';

abstract interface class HomeDataSource {
  const HomeDataSource();

  Future<GenericResponse<dynamic>> getHome();
}

class HomeDataSourceImpl implements HomeDataSource {
  HomeDataSourceImpl(this._networkInfo, this._apis);

  final NetworkInfo _networkInfo;
  final HomeService _apis;

  @override
  Future<GenericResponse<dynamic>> getHome() async {
    try {
      final response = await request(_networkInfo, () {
        return _apis.getHome();
      });

      return response;
    } on ApiException {
      rethrow;
    } on NetworkException {
      rethrow;
    }
  }
}
