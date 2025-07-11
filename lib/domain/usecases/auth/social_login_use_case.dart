import 'package:perfect_wedding_planner/index.dart';

class SocialLoginUC extends UseCaseWithParams<BaseResponse, SocialParams> {
  const SocialLoginUC(this._repository);

  final AuthRepository _repository;

  @override
  ResultFuture<BaseResponse> call(SocialParams params) =>
      _repository.socialLogin(params);
}
