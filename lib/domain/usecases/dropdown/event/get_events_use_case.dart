import 'package:perfect_wedding_planner/index.dart';

class GetEventsUC extends UseCaseWithoutParams<List<DropDown>> {
  const GetEventsUC(this._repository);

  final EventRepository _repository;

  @override
  ResultFuture<List<DropDown>> call() => _repository.getEvents();
}
