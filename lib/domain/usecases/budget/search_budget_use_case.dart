import 'package:perfect_wedding_planner/index.dart';

class SearchBudgetUC
    extends UseCaseWithParams<PaginationData<Budget>, PaginationParams> {
  const SearchBudgetUC(this._repository);

  final BudgetRepository _repository;

  @override
  ResultFuture<PaginationData<Budget>> call(PaginationParams params) =>
      _repository.searchBudget(params);
}
