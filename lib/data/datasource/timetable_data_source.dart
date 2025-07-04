import 'package:collection/collection.dart';
import 'package:perfect_wedding_planner/index.dart';
import 'package:perfect_wedding_planner/data/datasource/remote/services/timetable_service.dart';

abstract interface class TimetableDataSource {
  const TimetableDataSource();

  Future<PaginationData<Timetable>> getTimetables(PaginationParams params);

  Future<GenericResponse<Timetable>> createTimetable(TimetableParams params);

  Future<GenericResponse<Timetable>> getTimetableDetails(String params);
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
      final response = await request(_networkInfo, () {
        return _apis.getTimetables(params.page, params.limit, params);
      });
      if (response.data != null) {
        return response.data!;
      }
      throw ApiException(
        statusCode: response.status,
        message: response.message,
      );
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
      final response = await request(_networkInfo, () {
        return _apis.createTimetable(params);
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

      final details = await getTimetableDetails(response.data?.id ?? '');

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
  Future<GenericResponse<Timetable>> getTimetableDetails(String params) async {
    try {
      final response = await request(_networkInfo, () {
        return _apis.getTimetableDetails(params);
      });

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
