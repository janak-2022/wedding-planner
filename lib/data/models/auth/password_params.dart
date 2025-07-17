import 'package:freezed_annotation/freezed_annotation.dart';

part 'password_params.freezed.dart';
part 'password_params.g.dart';

@freezed
abstract class PasswordParams with _$PasswordParams {
  PasswordParams._();

  factory PasswordParams({
    @Default('') String currentPassword,
    @Default('') String newPassword,
  }) = _PasswordParams;

  factory PasswordParams.fromJson(Map<String, Object?> json) =>
      _$PasswordParamsFromJson(json);
}
