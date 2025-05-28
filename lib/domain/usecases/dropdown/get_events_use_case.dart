import 'package:perfect_wedding_planner/index.dart';

class GetEventsUseCase extends UseCaseWithoutParams<List<Dropdown>> {
  const GetEventsUseCase(this._repository);

  final DropdownRepository _repository;

  @override
  ResultFuture<List<Dropdown>> call() => _repository.getEvents();
}
