import 'package:perfect_wedding_planner/index.dart';

class GetAccommodationsUC extends UseCaseWithoutParams<List<DropDown>> {
  const GetAccommodationsUC(this._repository);

  final AccommodationRepository _repository;

  @override
  ResultFuture<List<DropDown>> call() => _repository.getAccommodations();
}
