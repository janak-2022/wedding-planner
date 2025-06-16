import 'package:perfect_wedding_planner/index.dart';

class GetBudgetDetailsUC
    extends UseCaseWithParams<GenericResponse<Budget>, String> {
  const GetBudgetDetailsUC(this._repository);

  final BudgetRepository _repository;

  @override
  ResultFuture<GenericResponse<Budget>> call(String params) =>
      _repository.getBudgetDetails(params);
}
