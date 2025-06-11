import 'package:perfect_wedding_planner/index.dart';

class GetChecklistUC extends UseCaseWithoutParams<Checklist> {
  const GetChecklistUC(this._repository);

  final ChecklistRepository _repository;

  @override
  ResultFuture<Checklist> call() => _repository.getChecklist();
}
