import 'package:perfect_wedding_planner/index.dart';

class MoveBudgetsUC
    extends UseCaseWithParams<BaseResponse, MoveDeleteParams> {
  const MoveBudgetsUC(this._repository);

  final BudgetRepository _repository;

  @override
  ResultFuture<BaseResponse> call(MoveDeleteParams params) =>
      _repository.moveBudget(params);
}
