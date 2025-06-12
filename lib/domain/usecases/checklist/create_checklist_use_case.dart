import 'package:perfect_wedding_planner/index.dart';

class CreateChecklistUC
    extends UseCaseWithParams<GenericResponse<Checklist>, ChecklistParams> {
  const CreateChecklistUC(this._repository);

  final ChecklistRepository _repository;

  @override
  ResultFuture<GenericResponse<Checklist>> call(ChecklistParams param) =>
      _repository.createChecklist(param);
}
