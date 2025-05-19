import 'package:perfect_wedding_planner/index.dart';

class AuthUC extends UseCaseWithoutParams<InitialData> {
  const AuthUC(this._repository);

  final AuthRepository _repository;

  @override
  ResultFuture<InitialData> call() => _repository.authenticated();
}
