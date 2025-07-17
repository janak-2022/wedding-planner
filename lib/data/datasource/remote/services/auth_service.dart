import 'package:dio/dio.dart' hide Headers;
import 'package:perfect_wedding_planner/index.dart';
import 'package:retrofit/retrofit.dart';

part 'auth_service.g.dart';

@RestApi()
abstract class AuthService {
  factory AuthService(Dio dio, {required String baseUrl}) = _AuthService;

  @POST(epLogin)
  Future<HttpResponse<BaseResponse>> login(@Body() LoginParams params);

  @POST(epSignUp)
  Future<HttpResponse<BaseResponse>> signup(@Body() RegisterParams params);

  @POST(epSocialLogin)
  Future<HttpResponse<BaseResponse>> socialLogin(@Body() SocialParams params);

  @POST(epSocialSignUp)
  Future<HttpResponse<BaseResponse>> socialSignup(
    @Body() VerificationParams params,
  );

  @POST(epProfile)
  Future<HttpResponse<GenericResponse<UserProfile>>> getProfile();

  @POST(epResendCode)
  Future<HttpResponse<BaseResponse>> resendCode(
    @Body() VerificationParams params,
  );

  @POST(epVerifyCode)
  Future<HttpResponse<BaseResponse>> verifyCode(
    @Body() VerificationParams params,
  );

  @POST(epValidateCode)
  Future<HttpResponse<GenericResponse<VerificationData>>> validateCode(
    @Body() VerificationParams params,
  );

  @POST(epForgotPassword)
  Future<HttpResponse<BaseResponse>> forgotPassword(
    @Body() VerificationParams params,
  );

  @POST(epResetPassword)
  Future<HttpResponse<BaseResponse>> resetPassword(
    @Body() VerificationParams params,
  );

  @PATCH(epChangePassword)
  Future<HttpResponse<BaseResponse>> changePassword(
    @Body() PasswordParams params,
  );

  @PUT(epProfileUpdate)
  Future<HttpResponse<BaseResponse>> updateProfile(
    @Body() ProfileParams params,
  );

  @POST(epLogout)
  Future<HttpResponse<BaseResponse>> logout();

  @DELETE(epProfileUpdate)
  Future<HttpResponse<BaseResponse>> deleteAccount();
}
