import 'package:collection/collection.dart';
import 'package:perfect_wedding_planner/index.dart';

abstract interface class TimetableDataSource {
  const TimetableDataSource();

  Future<List<Timetable>> getTimetables(PaginationParams params);

  Future<PaginationData<Timetable>> getTimetablesPaginated(
    PaginationParams params,
  );

  Future<GenericResponse<Timetable>> createTimetable(TimetableParams params);

  Future<GenericResponse<Timetable>> getTimetableDetails(String params);
}

class TimetableDataSourceImpl implements TimetableDataSource {
  TimetableDataSourceImpl(this._networkInfo, this._apis, this._service);

  final NetworkInfo _networkInfo;
  final TimetableService _apis;
  final MasterService _service;

  @override
  Future<List<Timetable>> getTimetables(PaginationParams params) async {
    try {
      final response = await request(_networkInfo, () {
        return _apis.getTimetables(params.page, params.limit, params);
      });

      return response.data?.docs ?? [];
    } on ApiException {
      rethrow;
    } on NetworkException {
      rethrow;
    }
  }

  @override
  Future<PaginationData<Timetable>> getTimetablesPaginated(
    PaginationParams params,
  ) async {
    try {
      final response = await request(_networkInfo, () {
        return _apis.getTimetables(params.page, params.limit, params);
      });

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
