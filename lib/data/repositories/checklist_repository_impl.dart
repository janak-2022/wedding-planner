import 'package:dartz/dartz.dart';
import 'package:perfect_wedding_planner/index.dart';

class ChecklistRepositoryImpl implements ChecklistRepository {
  ChecklistRepositoryImpl(this._dataSource);

  final ChecklistDataSource _dataSource;

  @override
  ResultFuture<List<ChecklistGroup>> getChecklists(
    PaginationParams params,
  ) async {
    try {
      final result = await _dataSource.getChecklists(params);
      return Right(result);
    } on ApiException catch (e) {
      return Left(Failure.fromApiException(e));
    } on NetworkException catch (e) {
      return Left(Failure.fromNetworkException(e));
    }
  }

  @override
  ResultFuture<GenericResponse<Checklist>> createChecklist(
    ChecklistParams params,
  ) async {
    try {
      final result = await _dataSource.createChecklist(params);
      return Right(result);
    } on ApiException catch (e) {
      return Left(Failure.fromApiException(e));
    } on NetworkException catch (e) {
      return Left(Failure.fromNetworkException(e));
    }
  }

  @override
  ResultFuture<GenericResponse<Checklist>> updateChecklist(
    ChecklistParams params,
  ) async {
    try {
      final result = await _dataSource.updateChecklist(params);
      return Right(result);
    } on ApiException catch (e) {
      return Left(Failure.fromApiException(e));
    } on NetworkException catch (e) {
      return Left(Failure.fromNetworkException(e));
    }
  }

  @override
  ResultFuture<GenericResponse<Checklist>> getChecklistDetails(
    String params,
  ) async {
    try {
      final result = await _dataSource.getChecklistDetails(params);
      return Right(result);
    } on ApiException catch (e) {
      return Left(Failure.fromApiException(e));
    } on NetworkException catch (e) {
      return Left(Failure.fromNetworkException(e));
    }
  }

  @override
  ResultFuture<BaseResponse> deleteChecklist(String params) async {
    try {
      final result = await _dataSource.deleteChecklist(params);
      return Right(result);
    } on ApiException catch (e) {
      return Left(Failure.fromApiException(e));
    } on NetworkException catch (e) {
      return Left(Failure.fromNetworkException(e));
    }
  }

  @override
  ResultFuture<ChecklistAnalytics> getAnalytics(AnalyticsParams params) async {
    try {
      final result = await _dataSource.getAnalytics(params);
      return Right(result);
    } on ApiException catch (e) {
      return Left(Failure.fromApiException(e));
    } on NetworkException catch (e) {
      return Left(Failure.fromNetworkException(e));
    }
  }

  @override
  ResultFuture<BaseResponse> moveCheckLists(MoveDeleteParams params) async {
    try {
      final result = await _dataSource.moveCheckLists(params);
      return Right(result);
    } on ApiException catch (e) {
      return Left(Failure.fromApiException(e));
    } on NetworkException catch (e) {
      return Left(Failure.fromNetworkException(e));
    }
  }

  @override
  ResultFuture<BaseResponse> deleteCheckLists(MoveDeleteParams params) async {
    try {
      final result = await _dataSource.deleteCheckLists(params);
      return Right(result);
    } on ApiException catch (e) {
      return Left(Failure.fromApiException(e));
    } on NetworkException catch (e) {
      return Left(Failure.fromNetworkException(e));
    }
  }

  @override
  ResultFuture<PaginationData<Checklist>> searchCheckList(
    PaginationParams params,
  ) async {
    try {
      final result = await _dataSource.searchCheckList(params);
      return Right(result);
    } on ApiException catch (e) {
      return Left(Failure.fromApiException(e));
    } on NetworkException catch (e) {
      return Left(Failure.fromNetworkException(e));
    }
  }
}
