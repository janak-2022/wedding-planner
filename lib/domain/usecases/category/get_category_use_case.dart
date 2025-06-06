import 'package:perfect_wedding_planner/index.dart';

class GetCategoryUC extends UseCaseWithoutParams<List<Category>> {
  const GetCategoryUC(this._repository);

  final CategoryRepository _repository;

  @override
  ResultFuture<List<Category>> call() => _repository.getCategory();
}
