import 'package:perfect_wedding_planner/index.dart';

class WeddingUsersUC extends UseCaseWithParams<List<WeddingUsers>, String> {
  const WeddingUsersUC(this._repository);

  final WeddingRepository _repository;

  @override
  ResultFuture<List<WeddingUsers>> call(String params) =>
      _repository.getWeddingUsers();
}
