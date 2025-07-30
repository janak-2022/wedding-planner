import 'package:dartz/dartz.dart';
import 'package:perfect_wedding_planner/index.dart';

class CountdownRepositoryImpl implements CountdownRepository {
  CountdownRepositoryImpl(this._dataSource);

  final CountdownDataSourceImpl _dataSource;

  @override
  ResultFuture<List<Countdown>> getCountdowns(PaginationParams params) async {
    try {
      final result = await _dataSource.getCountdowns(params);
      return Right(result);
    } on ApiException catch (e) {
      return Left(Failure.fromApiException(e));
    } on NetworkException catch (e) {
      return Left(Failure.fromNetworkException(e));
    }
  }

  @override
  ResultFuture<GenericResponse<Countdown>> createCountdown(
    CountdownParams params,
  ) async {
    try {
      final result = await _dataSource.createCountdown(params);
      return Right(result);
    } on ApiException catch (e) {
      return Left(Failure.fromApiException(e));
    } on NetworkException catch (e) {
      return Left(Failure.fromNetworkException(e));
    }
  }

  @override
  ResultFuture<GenericResponse<Countdown>> updateCountdown(
    CountdownParams params,
  ) async {
    try {
      final result = await _dataSource.updateCountdown(params);
      return Right(result);
    } on ApiException catch (e) {
      return Left(Failure.fromApiException(e));
    } on NetworkException catch (e) {
      return Left(Failure.fromNetworkException(e));
    }
  }

  @override
  ResultFuture<BaseResponse> deleteCountdown(String params) async {
    try {
      final result = await _dataSource.deleteCountdown(params);
      return Right(result);
    } on ApiException catch (e) {
      return Left(Failure.fromApiException(e));
    } on NetworkException catch (e) {
      return Left(Failure.fromNetworkException(e));
    }
  }

  @override
  ResultFuture<GenericResponse<Countdown>> getCountdown(String params) async {
    try {
      final result = await _dataSource.getCountdown(params);
      return Right(result);
    } on ApiException catch (e) {
      return Left(Failure.fromApiException(e));
    } on NetworkException catch (e) {
      return Left(Failure.fromNetworkException(e));
    }
  }
}
