import 'package:perfect_wedding_planner/index.dart';

class DeleteChecklistUC extends UseCaseWithParams<BaseResponse, String> {
  const DeleteChecklistUC(this._repository);

  final ChecklistRepository _repository;

  @override
  ResultFuture<BaseResponse> call(String params) =>
      _repository.deleteChecklist(params);
}
