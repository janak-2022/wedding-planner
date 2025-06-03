import 'package:perfect_wedding_planner/index.dart';

class GetGuestDetailsUC
    extends UseCaseWithParams<GenericResponse<Guest>, String> {
  const GetGuestDetailsUC(this._repository);

  final GuestRepository _repository;

  @override
  ResultFuture<GenericResponse<Guest>> call(String params) =>
      _repository.getGuestDetails(params);
}
