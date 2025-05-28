import 'package:perfect_wedding_planner/index.dart';

abstract interface class TableRepository {
  const TableRepository();

  ResultFuture<List<DropDown>> getTables();

  ResultFuture<GenericResponse<DropDown>> createTable(DropDownParams params);
}
