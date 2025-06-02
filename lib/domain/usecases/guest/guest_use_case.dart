import 'package:perfect_wedding_planner/index.dart';

class CreateGuestUC
    extends UseCaseWithParams<GenericResponse<String>, GuestParams> {
  const CreateGuestUC(this._repository);

  final GuestRepository _repository;

  @override
  ResultFuture<GenericResponse<String>> call(GuestParams params) =>
      _repository.createTable(params);
}
