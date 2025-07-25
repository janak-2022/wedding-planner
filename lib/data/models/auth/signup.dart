import 'package:freezed_annotation/freezed_annotation.dart';

part 'signup.freezed.dart';
part 'signup.g.dart';

String? _emptyToNull(String? value) {
  return (value == null || value.isEmpty) ? null : value;
}

@freezed
abstract class RegisterParams with _$RegisterParams {
  RegisterParams._();

  factory RegisterParams({
    @Default('') String name,
    @Default('') String email,
    @Default('') String mobile,
    @Default('') String countryDialCode,
    @Default('') String password,
    @Default('') String currency,
    @Default('') String language,
    @JsonKey(toJson: _emptyToNull)
    @JsonKey(includeIfNull: false)
    String? inviteCode,
    @JsonKey(includeToJson: false) @Default(false) bool socialAuth,
  }) = _RegisterParams;

  factory RegisterParams.fromJson(Map<String, Object?> json) =>
      _$RegisterParamsFromJson(json);
}
