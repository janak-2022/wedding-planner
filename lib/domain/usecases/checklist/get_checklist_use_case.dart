import 'package:perfect_wedding_planner/index.dart';

class GetChecklistUC
    extends UseCaseWithParams<GenericResponse<Checklist>, String> {
  const GetChecklistUC(this._repository);

  final ChecklistRepository _repository;

  @override
  ResultFuture<GenericResponse<Checklist>> call(String params) =>
      _repository.getChecklistDetails(params);
}
