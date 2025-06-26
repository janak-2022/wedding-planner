import 'package:perfect_wedding_planner/index.dart';

class LoginUC extends UseCaseWithParams<BaseResponse, LoginParams> {
  const LoginUC(this._repository);

  final AuthRepository _repository;

  @override
  ResultFuture<BaseResponse> call(LoginParams params) => _repository.login(params);

  Future<LoginParams> getLoginParams() async => await _repository.getLoginParams();
}
