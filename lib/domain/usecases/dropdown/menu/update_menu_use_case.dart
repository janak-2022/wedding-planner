import 'package:perfect_wedding_planner/index.dart';

class UpdateMenuUC
    extends UseCaseWithParams<GenericResponse<DropDown>, DropDownParams> {
  const UpdateMenuUC(this._repository);

  final MenuRepository _repository;

  @override
  ResultFuture<GenericResponse<DropDown>> call(DropDownParams params) =>
      _repository.updateMenu(params);
}
