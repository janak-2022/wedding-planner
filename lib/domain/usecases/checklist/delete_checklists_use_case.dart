import 'package:perfect_wedding_planner/index.dart';

class DeleteChecklistsUC
    extends UseCaseWithParams<BaseResponse, MoveDeleteParams> {
  const DeleteChecklistsUC(this._repository);

  final ChecklistRepository _repository;

  @override
  ResultFuture<BaseResponse> call(MoveDeleteParams params) =>
      _repository.deleteCheckLists(params);
}
