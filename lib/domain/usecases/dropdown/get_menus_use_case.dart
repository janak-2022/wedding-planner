
import 'package:perfect_wedding_planner/index.dart';

class GetMenusUseCase extends UseCaseWithoutParams<List<Dropdown>> {
  const GetMenusUseCase(this._repository);

  final DropdownRepository _repository;

  @override
  ResultFuture<List<Dropdown>> call() => _repository.getMenus();
}
