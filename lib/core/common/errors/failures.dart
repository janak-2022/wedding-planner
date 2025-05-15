import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:perfect_wedding_planner/index.dart';

part 'failures.freezed.dart';

@freezed
abstract class Failure with _$Failure {
  const Failure._();

  const factory Failure({
    required String message,
    required dynamic statusCode,
  }) = _Failure;
}

@freezed
abstract class CacheFailure with _$CacheFailure implements Failure {
  const factory CacheFailure({
    required String message,
    required dynamic statusCode,
  }) = _CacheFailure;

  const CacheFailure._();

  factory CacheFailure.fromException(CacheException exception) => CacheFailure(
    message: exception.message,
    statusCode: exception.statusCode,
  );
}

@freezed
abstract class ApiFailure with _$ApiFailure implements Failure {
  const factory ApiFailure({
    required String message,
    required dynamic statusCode,
  }) = _ApiFailure;

  const ApiFailure._();

  factory ApiFailure.fromException(ApiException exception) =>
      ApiFailure(message: exception.message, statusCode: exception.statusCode);
}

@freezed
abstract class NetworkFailure with _$NetworkFailure implements Failure {
  const factory NetworkFailure({
    required String message,
    required dynamic statusCode,
  }) = _NetworkFailure;

  const NetworkFailure._();

  factory NetworkFailure.fromException(NetworkException exception) =>
      NetworkFailure(
        message: exception.message,
        statusCode: exception.statusCode,
      );
}
