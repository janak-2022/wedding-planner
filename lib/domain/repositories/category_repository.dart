import 'package:perfect_wedding_planner/index.dart';

abstract interface class CategoryRepository {
  const CategoryRepository();

  ResultFuture<List<Category>> getCategory();

  ResultFuture<GenericResponse<Category>> createCategory(Category param);

  ResultFuture<GenericResponse<Category>> updateCategory(Category param);

  ResultFuture<GenericResponse<Category>> deleteCategory(String param);
}
