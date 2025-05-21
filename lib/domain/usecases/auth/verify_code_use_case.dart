import 'package:perfect_wedding_planner/index.dart';

class VerifyCodeUC extends UseCaseWithParams<BaseResponse, VerificationParams> {
  const VerifyCodeUC(this._repository);

  final AuthRepository _repository;

  @override
  ResultFuture<BaseResponse> call(VerificationParams params) =>
      _repository.verifyCode(params);
}
