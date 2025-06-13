import 'package:perfect_wedding_planner/index.dart';

class UpdateTagUC
    extends UseCaseWithParams<GenericResponse<DropDown>, DropDownParams> {
  const UpdateTagUC(this._repository);

  final TagRepository _repository;

  @override
  ResultFuture<GenericResponse<DropDown>> call(DropDownParams params) =>
      _repository.updateTag(params);
}
