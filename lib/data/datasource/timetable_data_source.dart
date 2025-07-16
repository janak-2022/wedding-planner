import 'package:collection/collection.dart';
import 'package:perfect_wedding_planner/index.dart';

abstract interface class TimetableDataSource {
  const TimetableDataSource();

  Future<List<Timetable>> getTemplates(PaginationParams params);

  Future<List<Timetable>> getTimetables(PaginationParams params);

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
  Future<List<Timetable>> getTemplates(PaginationParams params) async {
    try {
      final response = await request(
        _networkInfo,
        () => _apis.getTemplates(params.page, params.limit, params),
      );

      return response.data?.docs ?? [];
    } on ApiException {
      rethrow;
    } on NetworkException {
      rethrow;
    }
  }

  @override
  Future<List<Timetable>> getTimetables(
    PaginationParams params,
  ) async {
    try {
      final response = await request(
        _networkInfo,
        () => _apis.getTimetables(params.page, params.limit, params),
      );

      return response.data?.docs ?? [];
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

      if (params.cover) {
        await requestUploadMultiples(
          _networkInfo,
          _service,
          files: response.data?.images ?? [],
          attachments: [params.coverUrl ?? ''],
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

      if (params.cover) {
        await requestUploadMultiples(
          _networkInfo,
          _service,
          files: response.data?.images ?? [],
          attachments: [params.coverUrl ?? ''],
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
