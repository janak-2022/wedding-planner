import 'package:perfect_wedding_planner/index.dart';

class UpdateTableUC
    extends UseCaseWithParams<GenericResponse<DropDown>, DropDownParams> {
  const UpdateTableUC(this._repository);

  final TableRepository _repository;

  @override
  ResultFuture<GenericResponse<DropDown>> call(DropDownParams params) =>
      _repository.updateTable(params);
}
