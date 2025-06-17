import 'package:perfect_wedding_planner/index.dart';

class DeleteBudgetUC extends UseCaseWithParams<BaseResponse, String> {
  const DeleteBudgetUC(this._repository);

  final BudgetRepository _repository;

  @override
  ResultFuture<BaseResponse> call(String params) =>
      _repository.deleteBudget(params);
}
