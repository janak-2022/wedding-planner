import 'package:perfect_wedding_planner/index.dart';

class GetGuestUC
    extends UseCaseWithParams<GenericResponse<Guest>, String> {
  const GetGuestUC(this._repository);

  final GuestRepository _repository;

  @override
  ResultFuture<GenericResponse<Guest>> call(String params) =>
      _repository.getGuestDetails(params);
}
