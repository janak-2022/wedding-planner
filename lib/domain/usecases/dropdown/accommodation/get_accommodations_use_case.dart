import 'package:perfect_wedding_planner/index.dart';

class GetAccommodationsUseCase extends UseCaseWithoutParams<List<DropDown>> {
  const GetAccommodationsUseCase(this._repository);

  final AccommodationRepository _repository;

  @override
  ResultFuture<List<DropDown>> call() => _repository.getAccommodations();
}
