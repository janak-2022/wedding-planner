import 'package:perfect_wedding_planner/index.dart';

class GetTagsUseCase extends UseCaseWithoutParams<List<Dropdown>> {
  const GetTagsUseCase(this._repository);

  final DropdownRepository _repository;

  @override
  ResultFuture<List<Dropdown>> call() => _repository.getTags();
}
