import 'package:perfect_wedding_planner/index.dart';

class GetGuestsUC
    extends UseCaseWithParams<GenericResponse<List<Guest>>, PaginationParams> {
  const GetGuestsUC(this._repository);

  final GuestRepository _repository;

  @override
  ResultFuture<GenericResponse<List<Guest>>> call(PaginationParams params) =>
      _repository.getGuests(params);
}
