import 'package:perfect_wedding_planner/index.dart';

abstract interface class DropdownRepository {
  const DropdownRepository();

  ResultFuture<List<DropDown>> getMenus();
  ResultFuture<List<DropDown>> getTables();
  ResultFuture<List<DropDown>> getTags();

  ResultFuture<List<DropDown>> getEvents();

  ResultFuture<List<DropDown>> getRelationships();

  ResultFuture<List<DropDown>> getAccommodations();
}
