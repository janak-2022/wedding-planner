import 'package:perfect_wedding_planner/index.dart';

class SignupUC extends UseCaseWithParams<BaseResponse, RegisterParams> {
  const SignupUC(this._repository);

  final AuthRepository _repository;

  @override
  ResultFuture<BaseResponse> call(RegisterParams params) =>
      _repository.signup(params);
}
