import 'package:freezed_annotation/freezed_annotation.dart';

part 'verification.freezed.dart';

part 'verification.g.dart';

@freezed
abstract class VerificationParams with _$VerificationParams {
  VerificationParams._();

  factory VerificationParams({
    @JsonKey(name: 'countryDialCode') @Default('') String dialCode,
    @Default('') String mobile,
    @JsonKey(includeIfNull: false) String? otp,
  }) = _VerificationParams;

  factory VerificationParams.fromJson(Map<String, Object?> json) =>
      _$VerificationParamsFromJson(json);
}
