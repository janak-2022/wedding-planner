import 'package:perfect_wedding_planner/index.dart';

class UpdateBudgetUC
    extends UseCaseWithParams<GenericResponse<Budget>, CreateExpenseParam> {
  const UpdateBudgetUC(this._repository);

  final BudgetRepository _repository;

  @override
  ResultFuture<GenericResponse<Budget>> call(CreateExpenseParam param) =>
      _repository.updateBudget(param);
}
