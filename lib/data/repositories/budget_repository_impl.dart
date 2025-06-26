import 'package:dartz/dartz.dart';
import 'package:perfect_wedding_planner/index.dart';

class BudgetRepositoryImpl implements BudgetRepository {
  BudgetRepositoryImpl(this._dataSource);

  final BudgetDataSource _dataSource;

  @override
  ResultFuture<List<Budget>> getBudgets(PaginationParams params) async {
    try {
      final result = await _dataSource.getBudgets(params);
      return Right(result);
    } on ApiException catch (e) {
      return Left(Failure.fromApiException(e));
    } on NetworkException catch (e) {
      return Left(Failure.fromNetworkException(e));
    }
  }

  @override
  ResultFuture<List<BudgetGroup>> getBudgetGroups(PaginationParams params) async {
    try {
      final result = await _dataSource.getBudgetGroups(params);
      return Right(result);
    } on ApiException catch (e) {
      return Left(Failure.fromApiException(e));
    } on NetworkException catch (e) {
      return Left(Failure.fromNetworkException(e));
    }
  }

  @override
  ResultFuture<GenericResponse<Budget>> createExpanse(CreateExpenseParam params) async {
    try {
      final result = await _dataSource.createExpense(params);
      return Right(result);
    } on ApiException catch (e) {
      return Left(Failure.fromApiException(e));
    } on NetworkException catch (e) {
      return Left(Failure.fromNetworkException(e));
    }
  }

  @override
  ResultFuture<GenericResponse<Budget>> updateBudget(CreateExpenseParam params) async {
    try {
      final result = await _dataSource.updateBudget(params);
      return Right(result);
    } on ApiException catch (e) {
      return Left(Failure.fromApiException(e));
    } on NetworkException catch (e) {
      return Left(Failure.fromNetworkException(e));
    }
  }

  @override
  ResultFuture<BaseResponse> deleteBudget(String params) async {
    try {
      final result = await _dataSource.deleteBudget(params);
      return Right(result);
    } on ApiException catch (e) {
      return Left(Failure.fromApiException(e));
    } on NetworkException catch (e) {
      return Left(Failure.fromNetworkException(e));
    }
  }

  @override
  ResultFuture<GenericResponse<Budget>> getBudgetDetails(String params) async {
    try {
      final result = await _dataSource.getBudgetDetails(params);
      return Right(result);
    } on ApiException catch (e) {
      return Left(Failure.fromApiException(e));
    } on NetworkException catch (e) {
      return Left(Failure.fromNetworkException(e));
    }
  }

  @override
  ResultFuture<BudgetAnalytics> getAnalytics(AnalyticsParams params) async {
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
  ResultFuture<BaseResponse> moveBudgets(MoveDeleteParams params) async {
    try {
      final result = await _dataSource.moveBudgets(params);
      return Right(result);
    } on ApiException catch (e) {
      return Left(Failure.fromApiException(e));
    } on NetworkException catch (e) {
      return Left(Failure.fromNetworkException(e));
    }
  }

  @override
  ResultFuture<BaseResponse> deleteBudgets(MoveDeleteParams params) async {
    try {
      final result = await _dataSource.deleteBudgets(params);
      return Right(result);
    } on ApiException catch (e) {
      return Left(Failure.fromApiException(e));
    } on NetworkException catch (e) {
      return Left(Failure.fromNetworkException(e));
    }
  }

  @override
  ResultFuture<PaginationData<Budget>> searchBudget(PaginationParams params) async {
    try {
      final result = await _dataSource.searchBudget(params);
      return Right(result);
    } on ApiException catch (e) {
      return Left(Failure.fromApiException(e));
    } on NetworkException catch (e) {
      return Left(Failure.fromNetworkException(e));
    }
  }
}
