import 'package:dio/dio.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:perfect_wedding_planner/index.dart';

part 'exceptions.freezed.dart';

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

@freezed
abstract class ApiException with _$ApiException implements Exception {
  const factory ApiException({
    required String message,
    required int statusCode,
    ErrorBody? body,
  }) = _ApiException;

  const ApiException._();

  factory ApiException.fromDioError(DioException error) {
    switch (error.type) {
      case DioExceptionType.connectionTimeout:
      case DioExceptionType.sendTimeout:
      case DioExceptionType.receiveTimeout:
        return ApiException(
          statusCode: -3,
          message: error.message ?? 'Request timed out',
        );

      case DioExceptionType.badResponse:
        final data = error.response?.data;

        if (data is Map<String, dynamic>) {
          final body = ErrorBody.fromJson(data);

          return ApiException(
            statusCode: error.response?.statusCode ?? -1,
            message: body.message,
            body: body,
          );
        } else if (data is String) {
          return ApiException(
            statusCode: error.response?.statusCode ?? -1,
            message: data,
          );
        } else {
          return ApiException(
            statusCode: error.response?.statusCode ?? -1,
            message: 'Unexpected error format',
          );
        }
      case DioExceptionType.cancel:
        return ApiException(
          statusCode: -4,
          message: error.message ?? 'Request was cancelled',
        );

      default:
        return ApiException(
          statusCode: -5,
          message: error.message ?? 'Unexpected error occurred',
        );
    }
  }
}
