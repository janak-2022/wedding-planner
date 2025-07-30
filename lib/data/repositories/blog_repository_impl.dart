import 'package:dartz/dartz.dart';
import 'package:perfect_wedding_planner/index.dart';

class BlogRepositoryImpl implements BlogRepository {
  final BlogDataSource _dataSource;

  BlogRepositoryImpl(this._dataSource);

  @override
  ResultFuture<List<Blog>> getBlogs(
    PaginationParams params,
  ) async {
    try {
      final result = await _dataSource.getBlogs(params);
      return Right(result);
    } on ApiException catch (e) {
      return Left(Failure.fromApiException(e));
    } on NetworkException catch (e) {
      return Left(Failure.fromNetworkException(e));
    }
  }

  @override
  ResultFuture<Blog> getBlog(String params) async {
    try {
      final result = await _dataSource.getBlog(params);
      return Right(result);
    } on ApiException catch (e) {
      return Left(Failure.fromApiException(e));
    } on NetworkException catch (e) {
      return Left(Failure.fromNetworkException(e));
    }
  }

  @override
  ResultFuture<List<Blog>> getTips(PaginationParams params) async {
    try {
      final result = await _dataSource.getTips(params);
      return Right(result);
    } on ApiException catch (e) {
      return Left(Failure.fromApiException(e));
    } on NetworkException catch (e) {
      return Left(Failure.fromNetworkException(e));
    }
  }

  @override
  ResultFuture<Blog> getTipsDetails(String params) async {
    try {
      final result = await _dataSource.getTipsDetails(params);
      return Right(result);
    } on ApiException catch (e) {
      return Left(Failure.fromApiException(e));
    } on NetworkException catch (e) {
      return Left(Failure.fromNetworkException(e));
    }
  }

  @override
  ResultFuture<Blog> favourite(Blog params) async {
    try {
      final result = await _dataSource.favourite(params);
      return Right(result);
    } on ApiException catch (e) {
      return Left(Failure.fromApiException(e));
    } on NetworkException catch (e) {
      return Left(Failure.fromNetworkException(e));
    }
  }
}
