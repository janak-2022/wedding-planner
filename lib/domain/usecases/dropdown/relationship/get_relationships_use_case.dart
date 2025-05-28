import 'package:perfect_wedding_planner/index.dart';

class GetRelationshipsUC extends UseCaseWithoutParams<List<DropDown>> {
  const GetRelationshipsUC(this._repository);

  final RelationshipRepository _repository;

  @override
  ResultFuture<List<DropDown>> call() => _repository.getRelationships();
}
