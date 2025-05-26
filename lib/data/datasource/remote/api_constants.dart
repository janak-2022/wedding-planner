import 'package:perfect_wedding_planner/index.dart';

const pkFCMToken = 'fcm-token';

const String baseUrl = String.fromEnvironment(ekBaseUrl);

const _prefixApiApp = 'api/app';

const _prefixAppAuth = '$_prefixApiApp/auth';
const _prefixUser = '$_prefixApiApp/user';
const _prefixWedding = '$_prefixApiApp/wedding';

const _prefixUserProfile = '$_prefixUser/profile';

// Api EndPoints
const epLogin = '$_prefixAppAuth/login';
const epSignUp = '$_prefixAppAuth/signup';
const epProfile = '$_prefixUserProfile/me';
const epVerifyCode = '$_prefixAppAuth/verify-user';
const epResendCode = '$_prefixAppAuth/verify-user/resend';
const epValidateCode = '$_prefixAppAuth/validate-otp';
const epForgotPassword = '$_prefixAppAuth/forgot-password';
const epResetPassword = '$_prefixAppAuth/reset-password';
const epWeddingCreate = '$_prefixWedding/create';
