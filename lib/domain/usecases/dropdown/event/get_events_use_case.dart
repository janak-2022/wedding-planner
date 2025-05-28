import 'package:perfect_wedding_planner/index.dart';

class GetEventsUseCase extends UseCaseWithoutParams<List<DropDown>> {
  const GetEventsUseCase(this._repository);

  final EventRepository _repository;

  @override
  ResultFuture<List<DropDown>> call() => _repository.getEvents();
}
