import 'package:perfect_wedding_planner/index.dart';

abstract interface class BudgetRepository {
  const BudgetRepository();

  ResultFuture<GenericResponse<Budget>> createExpanse(
    CreateExpenseParam params,
  );

  ResultFuture<GenericResponse<Budget>> getBudgetDetails(String params);

  ResultFuture<BudgetAnalytics> getAnalytics(AnalyticsParams params);
}
