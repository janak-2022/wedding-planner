import 'package:perfect_wedding_planner/index.dart';

class CreateBudgetUC
    extends UseCaseWithParams<GenericResponse<Budget>, CreateExpenseParam> {
  const CreateBudgetUC(this._repository);

  final BudgetRepository _repository;

  @override
  ResultFuture<GenericResponse<Budget>> call(CreateExpenseParam param) =>
      _repository.createExpanse(param);
}
