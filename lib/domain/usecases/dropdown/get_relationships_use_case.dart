import 'package:perfect_wedding_planner/index.dart';

class GetRelationshipsUseCase extends UseCaseWithoutParams<List<Dropdown>> {
  const GetRelationshipsUseCase(this._repository);

  final DropdownRepository _repository;

  @override
  ResultFuture<List<Dropdown>> call() => _repository.getRelationships();
}
