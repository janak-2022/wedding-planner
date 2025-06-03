import 'package:perfect_wedding_planner/index.dart';

class UpdateGuestUC
    extends UseCaseWithParams<GenericResponse<Guest>, GuestParams> {
  const UpdateGuestUC(this._repository);

  final GuestRepository _repository;

  @override
  ResultFuture<GenericResponse<Guest>> call(GuestParams params) =>
      _repository.updateGuest(params);
}
