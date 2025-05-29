import 'package:perfect_wedding_planner/index.dart';

abstract interface class MenuRepository {
  const MenuRepository();

  ResultFuture<List<DropDown>> getMenus();

  ResultFuture<GenericResponse<DropDown>> createMenu(DropDownParams params);

  ResultFuture<GenericResponse<DropDown>> updateMenu(DropDownParams params);
}
