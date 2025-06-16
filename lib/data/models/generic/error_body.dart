import 'package:freezed_annotation/freezed_annotation.dart';

part 'error_body.freezed.dart';

part 'error_body.g.dart';

@freezed
abstract class ErrorBody with _$ErrorBody {
  const ErrorBody._();

  const factory ErrorBody({
    @Default('') String status,
    @Default('') String message,
    @Default(true) bool isVerified,
  }) = _ErrorBody;

  factory ErrorBody.fromJson(Map<String, Object?> json) =>
      _$ErrorBodyFromJson(json);
}
