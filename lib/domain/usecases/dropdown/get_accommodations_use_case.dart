import 'package:perfect_wedding_planner/index.dart';

class GetAccommodationsUseCase extends UseCaseWithoutParams<List<Dropdown>> {
  const GetAccommodationsUseCase(this._repository);

  final DropdownRepository _repository;

  @override
  ResultFuture<List<Dropdown>> call() => _repository.getAccommodations();
}
