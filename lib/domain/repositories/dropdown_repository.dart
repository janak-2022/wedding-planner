import 'package:perfect_wedding_planner/index.dart';

abstract interface class DropdownRepository {
  const DropdownRepository();

  ResultFuture<List<Dropdown>> getMenus();
  ResultFuture<List<Dropdown>> getTables();
  ResultFuture<List<Dropdown>> getTags();

  ResultFuture<List<Dropdown>> getEvents();

  ResultFuture<List<Dropdown>> getRelationships();

  ResultFuture<List<Dropdown>> getAccommodations();
}
