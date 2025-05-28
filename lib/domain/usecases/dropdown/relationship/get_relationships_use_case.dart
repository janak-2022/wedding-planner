import 'package:perfect_wedding_planner/index.dart';

class GetRelationshipsUseCase extends UseCaseWithoutParams<List<DropDown>> {
  const GetRelationshipsUseCase(this._repository);

  final RelationshipRepository _repository;

  @override
  ResultFuture<List<DropDown>> call() => _repository.getRelationships();
}
