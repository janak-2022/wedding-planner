import 'package:perfect_wedding_planner/index.dart';

class SearchGuestUC
    extends UseCaseWithParams<PaginationData<Guest>, PaginationParams> {
  const SearchGuestUC(this._repository);

  final GuestRepository _repository;

  @override
  ResultFuture<PaginationData<Guest>> call(PaginationParams params) =>
      _repository.searchGuest(params);
}
