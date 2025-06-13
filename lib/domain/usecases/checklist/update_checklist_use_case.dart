import 'package:perfect_wedding_planner/index.dart';

class UpdateChecklistUC
    extends UseCaseWithParams<GenericResponse<Checklist>, ChecklistParams> {
  const UpdateChecklistUC(this._repository);

  final ChecklistRepository _repository;

  @override
  ResultFuture<GenericResponse<Checklist>> call(ChecklistParams param) =>
      _repository.updateChecklist(param);
}
