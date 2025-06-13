import 'package:perfect_wedding_planner/index.dart';

class SearchChecklistUC
    extends UseCaseWithParams<List<Checklist>, PaginationParams> {
  const SearchChecklistUC(this._repository);

  final ChecklistRepository _repository;

  @override
  ResultFuture<List<Checklist>> call(PaginationParams params) =>
      _repository.searchChecklist(params);
}
