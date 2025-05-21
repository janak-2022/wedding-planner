import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:perfect_wedding_planner/index.dart';

part 'failures.freezed.dart';

@freezed
abstract class Failure with _$Failure {
  const Failure._();

  const factory Failure.cache({
    required String message,
    required dynamic statusCode,
  }) = CacheFailure;

  const factory Failure.network({
    required String message,
    required dynamic statusCode,
  }) = NetworkFailure;

  const factory Failure.api({
    required String message,
    required dynamic statusCode,
    ErrorBody? body,
  }) = ApiFailure;

  factory Failure.fromCacheException(CacheException e) {
    return Failure.cache(message: e.message, statusCode: e.statusCode);
  }

  factory Failure.fromNetworkException(NetworkException e) {
    return Failure.network(message: e.message, statusCode: e.statusCode);
  }

  factory Failure.fromApiException(ApiException e) {
    return Failure.api(
      message: e.message,
      statusCode: e.statusCode,
      body: e.body,
    );
  }
}
