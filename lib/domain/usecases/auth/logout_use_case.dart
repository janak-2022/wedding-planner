import 'package:perfect_wedding_planner/index.dart';

class LogoutUC extends UseCaseWithoutParams<bool> {
  const LogoutUC(this._repository);

  final ProfileRepository _repository;

  @override
  ResultFuture<bool> call() => _repository.logout();
}
