import 'package:perfect_wedding_planner/index.dart';

class GetTipsDetailsUC extends UseCaseWithParams<Blog, String> {
  const GetTipsDetailsUC(this._repository);

  final BlogRepository _repository;

  @override
  ResultFuture<Blog> call(String params) =>
      _repository.getTipsDetails(params);
}
