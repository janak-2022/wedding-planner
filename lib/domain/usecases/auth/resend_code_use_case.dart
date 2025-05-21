import 'package:perfect_wedding_planner/index.dart';

class ResendCodeUC extends UseCaseWithParams<BaseResponse, VerificationParams> {
  const ResendCodeUC(this._repository);

  final AuthRepository _repository;

  @override
  ResultFuture<BaseResponse> call(VerificationParams params) =>
      _repository.resendCode(params);
}
