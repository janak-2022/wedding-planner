import 'package:perfect_wedding_planner/index.dart';

class GetBudgetGroupsUC extends UseCaseWithParams<List<BudgetGroup>, PaginationParams> {
  const GetBudgetGroupsUC(this._repository);

  final BudgetRepository _repository;

  @override
  ResultFuture<List<BudgetGroup>> call(PaginationParams param) =>
      _repository.getBudgetGroups(param);
}
