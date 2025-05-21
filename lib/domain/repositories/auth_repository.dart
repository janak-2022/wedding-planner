import 'package:perfect_wedding_planner/index.dart';

abstract interface class AuthRepository {
  const AuthRepository();

  ResultFuture<InitialData> authenticated();

  ResultFuture<InitialData> setIntroduction();

  ResultFuture<InitialData> setLanguageAndCurrency(LanguageAndCurrency params);

  ResultFuture<GenericResponse<UserProfile>> login(LoginParams params);

  ResultFuture<GenericResponse<UserProfile>> signup(RegisterParams params);

  ResultFuture<BaseResponse> resendCode(VerificationParams params);

  ResultFuture<BaseResponse> verifyCode(VerificationParams params);
}
