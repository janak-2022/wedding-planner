import 'package:perfect_wedding_planner/index.dart';

class GetGuestsUC
    extends
        UseCaseWithParams<GenericResponse<List<GuestGroup>>, PaginationParams> {
  const GetGuestsUC(this._repository);

  final GuestRepository _repository;

  @override
  ResultFuture<GenericResponse<List<GuestGroup>>> call(
    PaginationParams params,
  ) => _repository.getGuests(params);
}
