import 'package:dartz/dartz.dart';
import 'package:perfect_wedding_planner/index.dart';

class WeddingRepositoryImpl implements WeddingRepository {
  WeddingRepositoryImpl(this._dataSource);

  final WeddingDataSource _dataSource;

  @override
  ResultFuture<List<WeddingQuestion>> getWeddingQuestions() async {
    try {
      final result = await _dataSource.getWeddingQuestions();
      return Right(result);
    } on ApiException catch (e) {
      return Left(Failure.fromApiException(e));
    } on NetworkException catch (e) {
      return Left(Failure.fromNetworkException(e));
    }
  }

  @override
  ResultFuture<BaseResponse> createWedding(WeddingParams params) async {
    try {
      final result = await _dataSource.createWedding(params);
      return Right(result);
    } on ApiException catch (e) {
      return Left(Failure.fromApiException(e));
    } on NetworkException catch (e) {
      return Left(Failure.fromNetworkException(e));
    }
  }

  @override
  ResultFuture<BaseResponse> updateWedding(WeddingParams params) async {
    try {
      final result = await _dataSource.updateWedding(params);
      return Right(result);
    } on ApiException catch (e) {
      return Left(Failure.fromApiException(e));
    } on NetworkException catch (e) {
      return Left(Failure.fromNetworkException(e));
    }
  }

  @override
  ResultFuture<List<WeddingUsers>> getWeddingUsers() async {
    try {
      final result = await _dataSource.getWeddingUsers();
      return Right(result);
    } on ApiException catch (e) {
      return Left(Failure.fromApiException(e));
    } on NetworkException catch (e) {
      return Left(Failure.fromNetworkException(e));
    }
  }
}
