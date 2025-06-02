import 'package:perfect_wedding_planner/index.dart';

class CreateEventUC
    extends UseCaseWithParams<GenericResponse<DropDown>, DropDownParams> {
  const CreateEventUC(this._repository);

  final EventRepository _repository;

  @override
  ResultFuture<GenericResponse<DropDown>> call(DropDownParams params) =>
      _repository.createEvent(params);
}
