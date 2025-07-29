import 'package:perfect_wedding_planner/index.dart';

class GetBlogUC extends UseCaseWithParams<Blog, String> {
  const GetBlogUC(this._repository);

  final BlogRepository _repository;

  @override
  ResultFuture<Blog> call(String params) => _repository.getBlog(params);
}
