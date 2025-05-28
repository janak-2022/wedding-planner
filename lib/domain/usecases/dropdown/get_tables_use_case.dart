
import 'package:perfect_wedding_planner/index.dart';

class GetTablesUseCase extends UseCaseWithoutParams<List<Dropdown>> {
  const GetTablesUseCase(this._repository);

  final DropdownRepository _repository;

  @override
  ResultFuture<List<Dropdown>> call() => _repository.getTables();
}
