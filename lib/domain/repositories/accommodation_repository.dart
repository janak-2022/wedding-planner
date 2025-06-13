import 'package:perfect_wedding_planner/index.dart';

abstract interface class AccommodationRepository {
  const AccommodationRepository();

  ResultFuture<List<DropDown>> getAccommodations();

  ResultFuture<GenericResponse<DropDown>> createAccommodation(
    DropDownParams params,
  );

  ResultFuture<GenericResponse<DropDown>> updateAccommodation(
    DropDownParams params,
  );
}
