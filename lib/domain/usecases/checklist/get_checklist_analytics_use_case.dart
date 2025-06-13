import 'package:perfect_wedding_planner/index.dart';

class GetChecklistAnalyticsUC
    extends UseCaseWithParams<ChecklistAnalytics, AnalyticsParams> {
  const GetChecklistAnalyticsUC(this._repository);

  final ChecklistRepository _repository;

  @override
  ResultFuture<ChecklistAnalytics> call(AnalyticsParams params,) =>
      _repository.getAnalytics(params);
}
