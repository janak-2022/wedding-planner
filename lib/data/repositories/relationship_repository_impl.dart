import 'package:dartz/dartz.dart';
import 'package:perfect_wedding_planner/index.dart';

class RelationshipRepositoryImpl implements RelationshipRepository {
  final RelationshipDataSource _dataSource;

  RelationshipRepositoryImpl(this._dataSource);

  @override
  ResultFuture<List<DropDown>> getRelationships() async {
    try {
      final result = await _dataSource.getRelationships();
      return Right(result);
    } on ApiException catch (e) {
      return Left(Failure.fromApiException(e));
    } on NetworkException catch (e) {
      return Left(Failure.fromNetworkException(e));
    }
  }

  @override
  ResultFuture<GenericResponse<DropDown>> createRelationship(
    DropDownParams params,
  ) async {
    try {
      final result = await _dataSource.createRelationship(params);
      return Right(result);
    } on ApiException catch (e) {
      return Left(Failure.fromApiException(e));
    } on NetworkException catch (e) {
      return Left(Failure.fromNetworkException(e));
    }
  }

  @override
  ResultFuture<GenericResponse<DropDown>> updateRelationship(
    DropDownParams params,
  ) async {
    try {
      final result = await _dataSource.updateRelationship(params);
      return Right(result);
    } on ApiException catch (e) {
      return Left(Failure.fromApiException(e));
    } on NetworkException catch (e) {
      return Left(Failure.fromNetworkException(e));
    }
  }
}
