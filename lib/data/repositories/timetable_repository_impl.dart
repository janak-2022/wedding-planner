import 'package:dartz/dartz.dart';
import 'package:perfect_wedding_planner/index.dart';

class TimetableRepositoryImpl implements TimetableRepository {
  TimetableRepositoryImpl(this._dataSource);

  final TimetableDataSource _dataSource;

  @override
  ResultFuture<List<Timetable>> getTemplates(PaginationParams params) async {
    try {
      final result = await _dataSource.getTemplates(params);
      return Right(result);
    } on ApiException catch (e) {
      return Left(Failure.fromApiException(e));
    } on NetworkException catch (e) {
      return Left(Failure.fromNetworkException(e));
    }
  }

  @override
  ResultFuture<List<Timetable>> getTimetables(PaginationParams params) async {
    try {
      final result = await _dataSource.getTimetables(params);
      return Right(result);
    } on ApiException catch (e) {
      return Left(Failure.fromApiException(e));
    } on NetworkException catch (e) {
      return Left(Failure.fromNetworkException(e));
    }
  }

  @override
  ResultFuture<GenericResponse<Timetable>> createTimetable(
    TimetableParams params,
  ) async {
    try {
      final result = await _dataSource.createTimetable(params);
      return Right(result);
    } on ApiException catch (e) {
      return Left(Failure.fromApiException(e));
    } on NetworkException catch (e) {
      return Left(Failure.fromNetworkException(e));
    }
  }

  @override
  ResultFuture<GenericResponse<Timetable>> updateTimetable(
    TimetableParams params,
  ) async {
    try {
      final result = await _dataSource.updateTimetable(params);
      return Right(result);
    } on ApiException catch (e) {
      return Left(Failure.fromApiException(e));
    } on NetworkException catch (e) {
      return Left(Failure.fromNetworkException(e));
    }
  }

  @override
  ResultFuture<BaseResponse> deleteEvent(String params) async {
    try {
      final result = await _dataSource.deleteEvent(params);
      return Right(result);
    } on ApiException catch (e) {
      return Left(Failure.fromApiException(e));
    } on NetworkException catch (e) {
      return Left(Failure.fromNetworkException(e));
    }
  }

  @override
  ResultFuture<GenericResponse<Timetable>> getTimetableDetails(
    String params,
  ) async {
    try {
      final result = await _dataSource.getTimetable(params);
      return Right(result);
    } on ApiException catch (e) {
      return Left(Failure.fromApiException(e));
    } on NetworkException catch (e) {
      return Left(Failure.fromNetworkException(e));
    }
  }
}
