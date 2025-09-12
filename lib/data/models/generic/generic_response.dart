import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:perfect_wedding_planner/index.dart';

part 'generic_response.freezed.dart';

part 'generic_response.g.dart';

mixin _ResponseFields {
  int get status;

  String get message;

  String get token;
}

@freezed
abstract class BaseResponse with _$BaseResponse, _ResponseFields {
  const BaseResponse._();

  const factory BaseResponse({
    @Default(0) int status,
    @Default('') String message,
    @Default('') String token,
    @Default([]) List<Gamification> gamification,
  }) = _BaseResponse;

  factory BaseResponse.fromJson(Map<String, Object?> json) =>
      _$BaseResponseFromJson(json);
}

@Freezed(genericArgumentFactories: true)
abstract class GenericResponse<T> with _$GenericResponse<T>, _ResponseFields {
  const GenericResponse._();

  const factory GenericResponse({
    @Default(0) int status,
    @Default('') String message,
    @Default('') String token,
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
