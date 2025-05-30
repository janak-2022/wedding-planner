import 'package:perfect_wedding_planner/index.dart';

class CreateGuestUC extends UseCaseWithParams<GenericResponse<Guest>, Guest> {
  const CreateGuestUC(this._repository);

  final GuestRepository _repository;

  @override
  ResultFuture<GenericResponse<Guest>> call(Guest params) =>
      _repository.createTable(params);
}
