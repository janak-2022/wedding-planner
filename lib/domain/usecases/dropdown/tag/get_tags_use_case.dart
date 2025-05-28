import 'package:perfect_wedding_planner/index.dart';

class GetTagsUC extends UseCaseWithoutParams<List<DropDown>> {
  const GetTagsUC(this._repository);

  final TagRepository _repository;

  @override
  ResultFuture<List<DropDown>> call() => _repository.getTags();
}
