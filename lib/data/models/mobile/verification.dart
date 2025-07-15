import 'package:freezed_annotation/freezed_annotation.dart';

part 'verification.freezed.dart';

part 'verification.g.dart';

@freezed
abstract class VerificationParams with _$VerificationParams {
  VerificationParams._();

  factory VerificationParams({
    @JsonKey(name: 'countryDialCode') @Default('') String dialCode,
    @Default('') String mobile,
    @JsonKey(includeIfNull: false) String? email,
    @JsonKey(includeIfNull: false) String? otp,
    @JsonKey(includeIfNull: false) String? hash,
    @JsonKey(includeIfNull: false) String? password,
    @JsonKey(includeFromJson: false, includeToJson: false)
    @Default(false)
    bool forgotPassword,
  }) = _VerificationParams;

  factory VerificationParams.fromJson(Map<String, Object?> json) =>
      _$VerificationParamsFromJson(json);
}

@freezed
abstract class VerificationData with _$VerificationData {
  VerificationData._();

  factory VerificationData({@Default('') String hash}) = _VerificationData;

  factory VerificationData.fromJson(Map<String, Object?> json) =>
      _$VerificationDataFromJson(json);
}
