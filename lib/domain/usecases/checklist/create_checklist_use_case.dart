import 'package:perfect_wedding_planner/index.dart';

class CreateChecklistUC
    extends UseCaseWithParams<BaseResponse, ChecklistParams> {
  const CreateChecklistUC(this._repository);

  final ChecklistRepository _repository;

  @override
  ResultFuture<BaseResponse> call(ChecklistParams param) =>
      _repository.createChecklist(param);
}
