import 'package:perfect_wedding_planner/index.dart';

class UpdateCategoryUC
    extends UseCaseWithParams<GenericResponse<Category>, Category> {
  const UpdateCategoryUC(this._repository);

  final CategoryRepository _repository;

  @override
  ResultFuture<GenericResponse<Category>> call(Category param) =>
      _repository.updateCategory(param);
}
