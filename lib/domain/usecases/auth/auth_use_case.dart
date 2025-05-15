import 'package:perfect_wedding_planner/index.dart';

class AuthUC extends UseCaseWithoutParams<bool> {
  const AuthUC(this._repository);

  final AuthRepository _repository;

  @override
  ResultFuture<bool> call() => _repository.authenticated();
}
