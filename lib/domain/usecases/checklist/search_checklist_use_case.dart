import 'package:perfect_wedding_planner/index.dart';

class SearchChecklistUC
    extends UseCaseWithParams<PaginationData<Checklist>, PaginationParams> {
  const SearchChecklistUC(this._repository);

  final ChecklistRepository _repository;

  @override
  ResultFuture<PaginationData<Checklist>> call(PaginationParams params) =>
      _repository.searchCheckList(params);
}
