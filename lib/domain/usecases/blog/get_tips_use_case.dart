import 'package:perfect_wedding_planner/index.dart';

class GetTipsUC extends UseCaseWithParams<List<Blog>, PaginationParams> {
  const GetTipsUC(this._repository);

  final BlogRepository _repository;

  @override
  ResultFuture<List<Blog>> call(PaginationParams params) =>
      _repository.getTips(params);
}
