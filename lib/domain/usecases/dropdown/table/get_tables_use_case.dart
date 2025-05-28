import 'package:perfect_wedding_planner/index.dart';

class GetTablesUC extends UseCaseWithoutParams<List<DropDown>> {
  const GetTablesUC(this._repository);

  final TableRepository _repository;

  @override
  ResultFuture<List<DropDown>> call() => _repository.getTables();
}
