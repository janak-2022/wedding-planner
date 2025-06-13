import 'package:perfect_wedding_planner/index.dart';

class ResetPasswordUC
    extends UseCaseWithParams<BaseResponse, VerificationParams> {
  const ResetPasswordUC(this._repository);

  final PasswordRepository _repository;

  @override
  ResultFuture<BaseResponse> call(VerificationParams params) =>
      _repository.resetPassword(params);
}
