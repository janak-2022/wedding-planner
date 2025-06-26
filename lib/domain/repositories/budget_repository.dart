import 'package:perfect_wedding_planner/index.dart';

abstract interface class BudgetRepository {
  const BudgetRepository();


  ResultFuture<List<Budget>> getBudgets(PaginationParams params);

  ResultFuture<List<BudgetGroup>> getBudgetGroups(PaginationParams params);

  ResultFuture<GenericResponse<Budget>> createExpanse(CreateExpenseParam params);

  ResultFuture<GenericResponse<Budget>> updateBudget(CreateExpenseParam params);

  ResultFuture<BaseResponse> deleteBudget(String params);

  ResultFuture<GenericResponse<Budget>> getBudgetDetails(String params);

  ResultFuture<BudgetAnalytics> getAnalytics(AnalyticsParams params);

  ResultFuture<BaseResponse> moveBudgets(MoveDeleteParams params);

  ResultFuture<BaseResponse> deleteBudgets(MoveDeleteParams params);

  ResultFuture<PaginationData<Budget>> searchBudget(PaginationParams params);
}
