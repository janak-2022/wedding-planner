import 'package:perfect_wedding_planner/index.dart';

abstract interface class RelationshipRepository {
  const RelationshipRepository();

  ResultFuture<List<DropDown>> getRelationships();

  ResultFuture<GenericResponse<DropDown>> createRelationship(
    DropDownParams params,
  );

  ResultFuture<GenericResponse<DropDown>> updateRelationship(
    DropDownParams params,
  );
}
