import 'package:perfect_wedding_planner/index.dart';

class UpdateAccommodationUC
    extends UseCaseWithParams<GenericResponse<DropDown>, DropDownParams> {
  const UpdateAccommodationUC(this._repository);

  final AccommodationRepository _repository;

  @override
  ResultFuture<GenericResponse<DropDown>> call(DropDownParams params) =>
      _repository.updateAccommodation(params);
}
