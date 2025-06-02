import 'package:perfect_wedding_planner/index.dart';

class CreateRelationshipUC
    extends UseCaseWithParams<GenericResponse<DropDown>, DropDownParams> {
  const CreateRelationshipUC(this._repository);

  final RelationshipRepository _repository;

  @override
  ResultFuture<GenericResponse<DropDown>> call(DropDownParams params) =>
      _repository.createRelationship(params);
}
