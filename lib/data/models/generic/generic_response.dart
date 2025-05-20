import 'package:freezed_annotation/freezed_annotation.dart';

part 'generic_response.freezed.dart';

part 'generic_response.g.dart';

@Freezed(genericArgumentFactories: true)
abstract class GenericResponse<T> with _$GenericResponse<T> {
  const GenericResponse._();

  const factory GenericResponse({
    @Default(0) int status,
    @Default('') String message,
    @Default('') String token,
    @Default(false) bool isVerified,
    T? data,
  }) = _GenericResponse<T>;

  factory GenericResponse.success({required String message, T? data}) {
    return GenericResponse(status: 200, message: message, data: data);
  }

  factory GenericResponse.fromJson(
    Map<String, dynamic> json,
    T Function(Object?) fromJsonT,
  ) => _$GenericResponseFromJson(json, fromJsonT);
}
