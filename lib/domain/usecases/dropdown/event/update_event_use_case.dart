import 'package:perfect_wedding_planner/index.dart';

class UpdateEventUC
    extends UseCaseWithParams<GenericResponse<DropDown>, DropDownParams> {
  const UpdateEventUC(this._repository);

  final EventRepository _repository;

  @override
  ResultFuture<GenericResponse<DropDown>> call(DropDownParams params) =>
      _repository.updateEvent(params);
}
