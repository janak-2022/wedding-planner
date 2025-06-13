import 'package:perfect_wedding_planner/index.dart';

class GuestSearchUC
    extends UseCaseWithParams<PaginationData<Guest>, PaginationParams> {
  const GuestSearchUC(this._repository);

  final GuestRepository _repository;

  @override
  ResultFuture<PaginationData<Guest>> call(PaginationParams params) =>
      _repository.guestSearch(params);

  Future<List<String>> getRecentSearch() => _repository.getRecentSearch();
}
