import 'package:perfect_wedding_planner/index.dart';

class CreateCategoryUC
    extends UseCaseWithParams<GenericResponse<Category>, Category> {
  const CreateCategoryUC(this._repository);

  final CategoryRepository _repository;

  @override
  ResultFuture<GenericResponse<Category>> call(Category param) =>
      _repository.createCategory(param);
}
