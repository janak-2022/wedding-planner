import 'package:perfect_wedding_planner/index.dart';

class CreateTagUC
    extends UseCaseWithParams<GenericResponse<DropDown>, DropDownParams> {
  const CreateTagUC(this._repository);

  final TagRepository _repository;

  @override
  ResultFuture<GenericResponse<DropDown>> call(DropDownParams params) =>
      _repository.createTag(params);
}
