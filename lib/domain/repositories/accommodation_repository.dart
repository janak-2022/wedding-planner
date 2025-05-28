import 'package:perfect_wedding_planner/index.dart';

abstract interface class AccommodationRepository {
  const AccommodationRepository();

  ResultFuture<List<DropDown>> getAccommodations();
}
