import 'package:perfect_wedding_planner/index.dart';

abstract interface class PasswordRepository {
  const PasswordRepository();

  ResultFuture<BaseResponse> forgotPassword(VerificationParams params);

  ResultFuture<BaseResponse> resetPassword(VerificationParams params);

  ResultFuture<BaseResponse> changePassword(PasswordParams params);
}
