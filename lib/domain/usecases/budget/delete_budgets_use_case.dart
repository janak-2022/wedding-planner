import 'package:perfect_wedding_planner/index.dart';

class DeleteBudgetsUC
    extends UseCaseWithParams<BaseResponse, MoveDeleteParams> {
  const DeleteBudgetsUC(this._repository);

  final BudgetRepository _repository;

  @override
  ResultFuture<BaseResponse> call(MoveDeleteParams params) =>
      _repository.deleteBudgets(params);
}
