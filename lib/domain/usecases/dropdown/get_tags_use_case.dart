import 'package:perfect_wedding_planner/index.dart';

class GetTagsUseCase extends UseCaseWithoutParams<List<DropDown>> {
  const GetTagsUseCase(this._repository);

  final DropdownRepository _repository;

  @override
  ResultFuture<List<DropDown>> call() => _repository.getTags();
}
