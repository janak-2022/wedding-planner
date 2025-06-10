import 'package:perfect_wedding_planner/index.dart';

class WeddingUsersUC extends UseCaseWithoutParams<List<WeddingUsers>> {
  const WeddingUsersUC(this._repository);

  final WeddingRepository _repository;

  @override
  ResultFuture<List<WeddingUsers>> call() => _repository.getWeddingUsers();
}
