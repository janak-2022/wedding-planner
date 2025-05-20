import 'package:perfect_wedding_planner/index.dart';

class SignupUC
    extends UseCaseWithParams<GenericResponse<UserProfile>, RegisterParams> {
  const SignupUC(this._repository);

  final AuthRepository _repository;

  @override
  ResultFuture<GenericResponse<UserProfile>> call(RegisterParams params) =>
      _repository.signup(params);
}
