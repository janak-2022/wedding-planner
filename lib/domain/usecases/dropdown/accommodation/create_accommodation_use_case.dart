import 'package:perfect_wedding_planner/index.dart';

class CreateAccommodationUC
    extends UseCaseWithParams<GenericResponse<DropDown>, DropDownParams> {
  const CreateAccommodationUC(this._repository);

  final AccommodationRepository _repository;

  @override
  ResultFuture<GenericResponse<DropDown>> call(DropDownParams params) =>
      _repository.createAccommodation(params);
}
