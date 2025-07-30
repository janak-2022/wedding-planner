import 'package:perfect_wedding_planner/index.dart';

class GetCountdownsUC
    extends UseCaseWithParams<List<Countdown>, PaginationParams> {
  const GetCountdownsUC(this._repository);

  final CountdownRepository _repository;

  @override
  ResultFuture<List<Countdown>> call(PaginationParams params) async {
    return await _repository.getCountdowns(params);
  }
}
