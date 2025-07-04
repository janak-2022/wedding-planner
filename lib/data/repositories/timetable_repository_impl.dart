import 'package:dartz/dartz.dart';
import 'package:perfect_wedding_planner/index.dart';

class TimetableRepositoryImpl implements TimetableRepository {
  TimetableRepositoryImpl(this._dataSource);

  final TimetableDataSource _dataSource;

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
  ResultFuture<PaginationData<Timetable>> getTimetablesPaginated(
    PaginationParams params,
  ) async {
    try {
      final result = await _dataSource.getTimetablesPaginated(params);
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
  ResultFuture<GenericResponse<Timetable>> getTimetableDetails(
    String params,
  ) async {
    try {
      final result = await _dataSource.getTimetableDetails(params);
      return Right(result);
    } on ApiException catch (e) {
      return Left(Failure.fromApiException(e));
    } on NetworkException catch (e) {
      return Left(Failure.fromNetworkException(e));
    }
  }
}
