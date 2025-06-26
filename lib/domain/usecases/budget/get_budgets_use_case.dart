import 'package:perfect_wedding_planner/index.dart';

class GetBudgetsUC extends UseCaseWithParams<List<Budget>, PaginationParams> {
  const GetBudgetsUC(this._repository);

  final BudgetRepository _repository;

  @override
  ResultFuture<List<Budget>> call(PaginationParams param) => _repository.getBudgets(param);
}
