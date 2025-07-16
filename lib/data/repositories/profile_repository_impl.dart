import 'package:dartz/dartz.dart';
import 'package:perfect_wedding_planner/index.dart';

class ProfileRepositoryImpl implements ProfileRepository {
  ProfileRepositoryImpl(this._dataSource);

  final ProfileDataSource _dataSource;

  @override
  ResultFuture<bool> logout() async {
    try {
      return Right(await _dataSource.logout());
    } on ApiException catch (e) {
      return Left(Failure.fromApiException(e));
    } on NetworkException catch (e) {
      return Left(Failure.fromNetworkException(e));
    } on CacheException catch (e) {
      return Left(Failure.fromCacheException(e));
    }
  }

  @override
  ResultFuture<UserProfile> getProfile() async {
    try {
      final result = await _dataSource.getProfile();
      return Right(result);
    } on ApiException catch (e) {
      return Left(Failure.fromApiException(e));
    } on NetworkException catch (e) {
      return Left(Failure.fromNetworkException(e));
    }
  }

  @override
  ResultFuture<UserProfile> getLocalProfile() async {
    try {
      final result = await _dataSource.getLocalProfile();
      return Right(result);
    } on ApiException catch (e) {
      return Left(Failure.fromApiException(e));
    } on NetworkException catch (e) {
      return Left(Failure.fromNetworkException(e));
    } on CacheException catch (e) {
      return Left(Failure.fromCacheException(e));
    }
  }

  @override
  ResultFuture<BaseResponse> updateProfile(UserProfile profile) async {
    try {
      final result = await _dataSource.updateProfile(profile);
      return Right(result);
    } on ApiException catch (e) {
      return Left(Failure.fromApiException(e));
    } on NetworkException catch (e) {
      return Left(Failure.fromNetworkException(e));
    } on CacheException catch (e) {
      return Left(Failure.fromCacheException(e));
    }
  }

  @override
  ResultFuture<bool> deleteAccount() async {
    try {
      return Right(await _dataSource.deleteAccount());
    } on ApiException catch (e) {
      return Left(Failure.fromApiException(e));
    } on NetworkException catch (e) {
      return Left(Failure.fromNetworkException(e));
    } on CacheException catch (e) {
      return Left(Failure.fromCacheException(e));
    }
  }
}
