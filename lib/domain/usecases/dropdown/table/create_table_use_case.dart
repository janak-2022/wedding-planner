import 'package:perfect_wedding_planner/index.dart';

class CreateTableUC
    extends UseCaseWithParams<GenericResponse<DropDown>, DropDownParams> {
  const CreateTableUC(this._repository);

  final TableRepository _repository;

  @override
  ResultFuture<GenericResponse<DropDown>> call(DropDownParams params) =>
      _repository.createTable(params);
}
