import 'package:perfect_wedding_planner/index.dart';

class CreateGuestUC
    extends UseCaseWithParams<GenericResponse<Guest>, GuestParams> {
  const CreateGuestUC(this._repository);

  final GuestRepository _repository;

  @override
  ResultFuture<GenericResponse<Guest>> call(GuestParams params) =>
      _repository.createGuest(params);
}
