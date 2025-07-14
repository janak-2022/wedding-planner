import 'package:perfect_wedding_planner/index.dart';

class SocialSignupUC
    extends UseCaseWithParams<BaseResponse, VerificationParams> {
  const SocialSignupUC(this._repository);

  final AuthRepository _repository;

  @override
  ResultFuture<BaseResponse> call(VerificationParams params) =>
      _repository.socialSignup(params);
}
