import 'package:perfect_wedding_planner/index.dart';

abstract interface class BudgetRepository {
  const BudgetRepository();

  ResultFuture<List<BudgetGroup>> getBudgets(PaginationParams params);

  ResultFuture<GenericResponse<Budget>> createExpanse(
    CreateExpenseParam params,
  );

  ResultFuture<GenericResponse<Budget>> updateBudget(
      CreateExpenseParam params,);

  ResultFuture<GenericResponse<Budget>> getBudgetDetails(String params);

  ResultFuture<BudgetAnalytics> getAnalytics(AnalyticsParams params);

  ResultFuture<BaseResponse> moveBudget(MoveDeleteParams params);

  ResultFuture<BaseResponse> deleteBudget(MoveDeleteParams params);

  ResultFuture<PaginationData<Budget>> searchBudget(PaginationParams params);
}
