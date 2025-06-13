import 'package:perfect_wedding_planner/index.dart';

class DeleteCategoryUC
    extends UseCaseWithParams<GenericResponse<Category>, String> {
  const DeleteCategoryUC(this._repository);

  final CategoryRepository _repository;

  @override
  ResultFuture<GenericResponse<Category>> call(String param) =>
      _repository.deleteCategory(param);
}
