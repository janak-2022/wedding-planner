import 'package:perfect_wedding_planner/index.dart';

class GetBudgetAnalyticsUC
    extends UseCaseWithParams<BudgetAnalytics, AnalyticsParams> {
  const GetBudgetAnalyticsUC(this._repository);

  final BudgetRepository _repository;

  @override
  ResultFuture<BudgetAnalytics> call(AnalyticsParams params) =>
      _repository.getAnalytics(params);
}
