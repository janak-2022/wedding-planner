import 'package:perfect_wedding_planner/index.dart';

class MoveChecklistsUC
    extends UseCaseWithParams<BaseResponse, MoveDeleteParams> {
  const MoveChecklistsUC(this._repository);

  final ChecklistRepository _repository;

  @override
  ResultFuture<BaseResponse> call(MoveDeleteParams params) =>
      _repository.moveCheckLists(params);
}
