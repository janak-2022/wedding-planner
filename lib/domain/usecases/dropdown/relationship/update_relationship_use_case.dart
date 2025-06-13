import 'package:perfect_wedding_planner/index.dart';

class UpdateRelationshipUC
    extends UseCaseWithParams<GenericResponse<DropDown>, DropDownParams> {
  const UpdateRelationshipUC(this._repository);

  final RelationshipRepository _repository;

  @override
  ResultFuture<GenericResponse<DropDown>> call(DropDownParams params) =>
      _repository.updateRelationship(params);
}
