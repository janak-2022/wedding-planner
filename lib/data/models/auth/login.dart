import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:perfect_wedding_planner/index.dart';

part 'login.freezed.dart';
part 'login.g.dart';

String? _emptyToNull(String? value) {
  return (value == null || value.isEmpty) ? null : value;
}

@freezed
abstract class LoginParams with _$LoginParams {
  LoginParams._();

  factory LoginParams({
    @JsonKey(includeIfNull: false) String? email,
    @JsonKey(includeIfNull: false) String? mobile,
    @JsonKey(includeIfNull: false) String? countryDialCode,
    required String password,
    @Default(false) bool rememberMe,
    @JsonKey(toJson: _emptyToNull)
    @JsonKey(includeIfNull: false)
    String? inviteCode,
  }) = _LoginParams;

  factory LoginParams.fromJson(Map<String, Object?> json) =>
      _$LoginParamsFromJson(json);
}

@freezed
abstract class InitialData with _$InitialData {
  InitialData._();

  factory InitialData({
    @Default(false) bool isIntroCompleted,
    @Default(false) bool isCurrencyUpdated,
    @Default(false) bool isAuthenticated,
  }) = _InitialData;

  factory InitialData.authenticated() => InitialData(
    isIntroCompleted: true,
    isCurrencyUpdated: true,
    isAuthenticated: true,
  );

  factory InitialData.fromJson(Map<String, Object?> json) =>
      _$InitialDataFromJson(json);
}

@freezed
abstract class SocialParams with _$SocialParams {
  SocialParams._();

  factory SocialParams({
    @Default('') String name,
    @Default('') String email,
    @Default('') String token,
    @Default('') String currency,
    @Default('') String language,
    @JsonKey(includeIfNull: false, toJson: _emptyToNull) String? inviteCode,
    @JsonKey(includeIfNull: false, toJson: _emptyToNull) String? referralCode,
    required AuthType type,
  }) = _SocialParams;

  factory SocialParams.fromJson(Map<String, Object?> json) =>
      _$SocialParamsFromJson(json);
}
