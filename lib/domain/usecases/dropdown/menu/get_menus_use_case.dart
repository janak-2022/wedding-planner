import 'package:perfect_wedding_planner/index.dart';

class GetMenusUC extends UseCaseWithoutParams<List<DropDown>> {
  const GetMenusUC(this._repository);

  final MenuRepository _repository;

  @override
  ResultFuture<List<DropDown>> call() => _repository.getMenus();
}
