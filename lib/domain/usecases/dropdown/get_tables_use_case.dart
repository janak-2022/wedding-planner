
import 'package:perfect_wedding_planner/index.dart';

class GetTablesUseCase extends UseCaseWithoutParams<List<DropDown>> {
  const GetTablesUseCase(this._repository);

  final DropdownRepository _repository;

  @override
  ResultFuture<List<DropDown>> call() => _repository.getTables();
}
