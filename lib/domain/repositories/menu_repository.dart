import 'package:perfect_wedding_planner/index.dart';

abstract interface class MenuRepository {
  const MenuRepository();

  ResultFuture<List<DropDown>> getMenus();
}
