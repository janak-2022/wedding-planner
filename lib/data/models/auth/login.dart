import 'package:freezed_annotation/freezed_annotation.dart';

part 'login.freezed.dart';

part 'login.g.dart';

@freezed
abstract class LoginParams with _$LoginParams {
  LoginParams._();

  factory LoginParams({
    @JsonKey(includeIfNull: false) String? email,
    @JsonKey(includeIfNull: false) String? mobile,
    @JsonKey(includeIfNull: false) String? countryDialCode,
    required String password,
    @Default(false) bool rememberMe,
  }) = _LoginParams;

  factory LoginParams.fromJson(Map<String, Object?> json) =>
      _$LoginParamsFromJson(json);
}

/*{
// ALTERNATIVE
"countryDialCode": "+91",
"mobile": "7623887060",
// ALTERNATIVE
// "email": "abbas.attarwala@openxcell.com",
"password": "Admin123",
"rememberMe":true
}*/

@freezed
abstract class InitialData with _$InitialData {
  InitialData._();

  factory InitialData({
    @Default(false) bool isIntroCompleted,
    @Default(false) bool isCurrencyUpdated,
  }) = _InitialData;

  factory InitialData.fromJson(Map<String, Object?> json) =>
      _$InitialDataFromJson(json);
}
