import 'package:collection/collection.dart';
import 'package:perfect_wedding_planner/index.dart';

abstract interface class TimetableDataSource {
  const TimetableDataSource();

  Future<PaginationData<Timetable>> getTimetables(PaginationParams params);

  Future<GenericResponse<Timetable>> createTimetable(TimetableParams params);

  Future<GenericResponse<Timetable>> updateTimetable(TimetableParams params);

  Future<BaseResponse> deleteEvent(String params);

  Future<GenericResponse<Timetable>> getTimetable(String params);
}

class TimetableDataSourceImpl implements TimetableDataSource {
  TimetableDataSourceImpl(this._networkInfo, this._apis, this._service);

  final NetworkInfo _networkInfo;
  final TimetableService _apis;
  final MasterService _service;

  @override
  Future<PaginationData<Timetable>> getTimetables(
    PaginationParams params,
  ) async {
    try {
      final response = await request(
        _networkInfo,
        () => _apis.getTimetables(params.page, params.limit, params),
      );

      return response.data ?? PaginationData<Timetable>();
    } on ApiException {
      rethrow;
    } on NetworkException {
      rethrow;
    }
  }

  @override
  Future<GenericResponse<Timetable>> createTimetable(
    TimetableParams params,
  ) async {
    try {
      final response = await request(
        _networkInfo,
        () => _apis.createTimetable(params),
      );

      final items = response.data?.details ?? [];

      if (items.isNotEmpty) {
        await Future.wait(
          items.mapIndexed((index, item) {
            return requestUpload(
              _networkInfo,
              _service,
              endpoint: item.data.url,
              filePath: params.image ?? '',
              fields: item.data.fields,
            );
          }).toList(),
          eagerError: true,
        );
      }

      final details = await getTimetable(response.data?.id ?? '');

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
  Future<GenericResponse<Timetable>> updateTimetable(
    TimetableParams params,
  ) async {
    try {
      final response = await request(_networkInfo, () {
        return _apis.updateTimetable(params, params.id ?? '');
      });

      final items = response.data?.details ?? [];

      if (items.isNotEmpty) {
        await Future.wait(
          items.mapIndexed((index, item) {
            return requestUpload(
              _networkInfo,
              _service,
              endpoint: item.data.url,
              filePath: params.image ?? '',
              fields: item.data.fields,
            );
          }).toList(),
          eagerError: true,
        );
      }

      final details = await getTimetable(response.data?.id ?? '');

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
  Future<BaseResponse> deleteEvent(String params) async {
    try {
      final response = await request(_networkInfo, () {
        return _apis.deleteEvent(params);
      });

      return response;
    } on ApiException {
      rethrow;
    } on NetworkException {
      rethrow;
    }
  }

  @override
  Future<GenericResponse<Timetable>> getTimetable(String params) async {
    try {
      final response = await request(
        _networkInfo,
        () => _apis.getTimetable(params),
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
