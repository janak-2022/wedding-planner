import 'package:perfect_wedding_planner/index.dart';

class TipsFavouriteUC extends UseCaseWithParams<Blog, Blog> {
  const TipsFavouriteUC(this._repository);

  final BlogRepository _repository;

  @override
  ResultFuture<Blog> call(Blog params) => _repository.favourite(params);
}
