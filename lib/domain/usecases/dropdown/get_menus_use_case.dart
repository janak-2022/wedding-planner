
import 'package:perfect_wedding_planner/index.dart';

class GetMenusUseCase extends UseCaseWithoutParams<List<DropDown>> {
  const GetMenusUseCase(this._repository);

  final DropdownRepository _repository;

  @override
  ResultFuture<List<DropDown>> call() => _repository.getMenus();
}
