import 'package:dartz/dartz.dart';
import 'package:perfect_wedding_planner/index.dart';

class PasswordRepositoryImpl implements PasswordRepository {
  PasswordRepositoryImpl(this._dataSource);

  final PasswordDataSource _dataSource;

  @override
  ResultFuture<BaseResponse> forgotPassword(VerificationParams params) async {
    try {
      final result = await _dataSource.forgotPassword(params);
      return Right(result);
    } on ApiException catch (e) {
      return Left(Failure.fromApiException(e));
    } on NetworkException catch (e) {
      return Left(Failure.fromNetworkException(e));
    }
  }

  @override
  ResultFuture<BaseResponse> resetPassword(VerificationParams params) async {
    try {
      final result = await _dataSource.resetPassword(params);
      return Right(result);
    } on ApiException catch (e) {
      return Left(Failure.fromApiException(e));
    } on NetworkException catch (e) {
      return Left(Failure.fromNetworkException(e));
    }
  }

  @override
  ResultFuture<BaseResponse> changePassword(PasswordParams params) async {
    try {
      final result = await _dataSource.changePassword(params);
      return Right(result);
    } on ApiException catch (e) {
      return Left(Failure.fromApiException(e));
    } on NetworkException catch (e) {
      return Left(Failure.fromNetworkException(e));
    } on CacheException catch (e) {
      return Left(Failure.fromCacheException(e));
    }
  }
}
