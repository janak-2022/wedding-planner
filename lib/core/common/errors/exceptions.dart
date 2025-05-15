import 'package:freezed_annotation/freezed_annotation.dart';

part 'exceptions.freezed.dart';

@freezed
abstract class ApiException with _$ApiException implements Exception {
  const factory ApiException({
    required String message,
    required int statusCode,
  }) = _ApiException;

  const ApiException._();
}

@freezed
abstract class CacheException with _$CacheException implements Exception {
  const factory CacheException({
    required String message,
    @Default(500) int statusCode,
  }) = _CacheException;

  const CacheException._();
}

@freezed
abstract class NetworkException with _$NetworkException implements Exception {
  const factory NetworkException({
    @Default(503) int statusCode,
    @Default('No internet connection. Please check your network settings.')
    String message,
  }) = _NetworkException;

  const NetworkException._();
}
