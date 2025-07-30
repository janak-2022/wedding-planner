import 'package:perfect_wedding_planner/index.dart';

abstract interface class CountdownDataSource {
  const CountdownDataSource();

  Future<List<Countdown>> getCountdowns(PaginationParams params);

  Future<GenericResponse<Countdown>> createCountdown(CountdownParams params);

  Future<GenericResponse<Countdown>> updateCountdown(CountdownParams params);

  Future<BaseResponse> deleteCountdown(String params);

  Future<GenericResponse<Countdown>> getCountdown(String params);
}

class CountdownDataSourceImpl implements CountdownDataSource {
  CountdownDataSourceImpl(this._networkInfo, this._apis, this._service);

  final NetworkInfo _networkInfo;
  final CountdownService _apis;
  final MasterService _service;

  @override
  Future<List<Countdown>> getCountdowns(PaginationParams params) async {
    try {
      final response = await request(
        _networkInfo,
        () => _apis.getCountdowns(params.page, params.limit, params),
      );

      return response.data?.docs ?? [];
    } on ApiException {
      rethrow;
    } on NetworkException {
      rethrow;
    }
  }

  @override
  Future<GenericResponse<Countdown>> createCountdown(
    CountdownParams params,
  ) async {
    try {
      final response = await request(
        _networkInfo,
        () => _apis.createCountdown(params),
      );

      if (params.cover) {
        await requestUploadMultiples(
          _networkInfo,
          _service,
          files: response.data?.images ?? [],
          attachments: [params.coverUrl ?? ''],
        );
      }

      final details = await getCountdown(response.data?.id ?? '');

      return GenericResponse.success(
        message: response.message,
        data: details.data,
      );
    } on ApiException {
      rethrow;
    } on NetworkException {
      rethrow;
    }
  }

  @override
  Future<GenericResponse<Countdown>> updateCountdown(
    CountdownParams params,
  ) async {
    try {
      final response = await request(_networkInfo, () {
        return _apis.updateCountdown(params, params.id ?? '');
      });

      if (params.cover) {
        await requestUploadMultiples(
          _networkInfo,
          _service,
          files: response.data?.images ?? [],
          attachments: [params.coverUrl ?? ''],
        );
      }

      final details = await getCountdown(response.data?.id ?? '');

      return GenericResponse.success(
        message: response.message,
        data: details.data,
      );
    } on ApiException {
      rethrow;
    } on NetworkException {
      rethrow;
    }
  }

  @override
  Future<BaseResponse> deleteCountdown(String params) async {
    try {
      final response = await request(_networkInfo, () {
        return _apis.deleteCountdown(params);
      });

      return response;
    } on ApiException {
      rethrow;
    } on NetworkException {
      rethrow;
    }
  }

  @override
  Future<GenericResponse<Countdown>> getCountdown(String params) async {
    try {
      final response = await request(
        _networkInfo,
        () => _apis.getCountdown(params),
      );

      return GenericResponse.success(
        message: response.message,
        data: response.data,
      );
    } on ApiException {
      rethrow;
    } on NetworkException {
      rethrow;
    }
  }
}
