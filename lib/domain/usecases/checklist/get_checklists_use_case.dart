import 'package:perfect_wedding_planner/index.dart';

class GetChecklistsUC
    extends UseCaseWithParams<List<ChecklistGroup>, PaginationParams> {
  const GetChecklistsUC(this._repository);

  final ChecklistRepository _repository;

  @override
  ResultFuture<List<ChecklistGroup>> call(PaginationParams params) =>
      _repository.getChecklists(params);
}
