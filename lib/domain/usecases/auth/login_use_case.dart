import 'package:perfect_wedding_planner/index.dart';

class LoginUC
    extends UseCaseWithParams<GenericResponse<UserProfile>, LoginParams> {
  const LoginUC(this._repository);

  final AuthRepository _repository;

  @override
  ResultFuture<GenericResponse<UserProfile>> call(LoginParams params) =>
      _repository.login(params);
}
