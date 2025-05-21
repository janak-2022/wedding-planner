import 'package:perfect_wedding_planner/index.dart';

class ForgotPasswordUC
    extends UseCaseWithParams<BaseResponse, VerificationParams> {
  const ForgotPasswordUC(this._repository);

  final PasswordRepository _repository;

  @override
  ResultFuture<BaseResponse> call(VerificationParams params) =>
      _repository.forgotPassword(params);
}
