import 'package:dartz/dartz.dart';
import 'package:perfect_wedding_planner/index.dart';

class TagRepositoryImpl implements TagRepository {
  final TagDataSource _dataSource;

  TagRepositoryImpl(this._dataSource);

  @override
  ResultFuture<List<DropDown>> getTags() async {
    try {
      final result = await _dataSource.getTags();
      return Right(result);
    } on ApiException catch (e) {
      return Left(Failure.fromApiException(e));
    } on NetworkException catch (e) {
      return Left(Failure.fromNetworkException(e));
    }
  }

  @override
  ResultFuture<GenericResponse<DropDown>> createTag(
    DropDownParams params,
  ) async {
    try {
      final result = await _dataSource.createTag(params);
      return Right(result);
    } on ApiException catch (e) {
      return Left(Failure.fromApiException(e));
    } on NetworkException catch (e) {
      return Left(Failure.fromNetworkException(e));
    }
  }

  @override
  ResultFuture<GenericResponse<DropDown>> updateTag(
    DropDownParams params,
  ) async {
    try {
      final result = await _dataSource.updateTag(params);
      return Right(result);
    } on ApiException catch (e) {
      return Left(Failure.fromApiException(e));
    } on NetworkException catch (e) {
      return Left(Failure.fromNetworkException(e));
    }
  }
}
