import 'package:perfect_wedding_planner/index.dart';

abstract interface class AuthRepository {
  const AuthRepository();

  ResultFuture<InitialData> authenticated();

  ResultFuture<InitialData> setIntroduction();

  ResultFuture<InitialData> setLanguageAndCurrency(LanguageAndCurrency params);

  ResultFuture<LanguageAndCurrency> getLanguageAndCurrency();

  Future<LoginParams> getLoginParams();

  ResultFuture<BaseResponse> login(LoginParams params);

  ResultFuture<BaseResponse> signup(RegisterParams params);

  ResultFuture<BaseResponse> socialLogin(SocialParams params);

  ResultFuture<BaseResponse> socialSignup(VerificationParams params);

  ResultFuture<BaseResponse> resendCode(VerificationParams params);

  ResultFuture<BaseResponse> verifyCode(VerificationParams params);

  ResultFuture<GenericResponse<VerificationData>> validateCode(
    VerificationParams params,
  );
}
