import 'package:perfect_wedding_planner/index.dart';

abstract interface class BlogRepository {
  const BlogRepository();

  ResultFuture<List<Blog>> getBlogs(PaginationParams params);

  ResultFuture<Blog> getBlog(String params);

  ResultFuture<List<Blog>> getTips(PaginationParams params);

  ResultFuture<Blog> getTipsDetails(String params);

  ResultFuture<Blog> favourite(Blog params);
}
