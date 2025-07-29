import 'package:perfect_wedding_planner/index.dart';

class GetBlogsUC extends UseCaseWithParams<List<Blog>, PaginationParams> {
  const GetBlogsUC(this._repository);

  final BlogRepository _repository;

  @override
  ResultFuture<List<Blog>> call(PaginationParams params) =>
      _repository.getBlogs(params);
}
