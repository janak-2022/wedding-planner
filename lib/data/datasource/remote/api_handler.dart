import 'package:dio/dio.dart';
import 'package:perfect_wedding_planner/index.dart';
import 'package:retrofit/dio.dart';

Future<GenericResponse<T>> request<T>(
  NetworkInfo networkInfo,
  Future<HttpResponse<GenericResponse<T>>> Function() call,
) async {
  try {
    // Check if the device is connected to the internet
    if (!await networkInfo.isConnected()) {
      throw const NetworkException();
    }

    // Execute the network call
    final response = await call();

    // Check if the response indicates success
    if (response.isSuccessful) {
      return response.data;
    }

    // Throw ApiException for non-success HTTP status codes
    throw ApiException(
      message: response.response.statusMessage ?? '',
      statusCode: response.response.statusCode ?? 0,
    );
  } on DioException catch (e, st) {
    /*// Handle Dio-specific exceptions
    //LoggerHelper.getLogger().severe('DioException', e, st);
    throw _handleDioError(e);*/
    throw ApiException(
      message: e.toString(),
      statusCode: e.response?.statusCode ?? 0,
    );
  } on ApiException catch (e, st) {
    // Re-throw ApiException to allow higher-level handling
    //LoggerHelper.getLogger(ClimeactionApp).severe('ApiException', e, st);
    rethrow;
  } catch (e, st) {
    //LoggerHelper.getLogger(ClimeactionApp).severe('Catch', e, st);
    // Catch any unexpected errors and wrap them in an ApiException
    throw ApiException(
      statusCode: -6, // Use a unique status code for unexpected errors
      message: 'An unexpected error occurred: ${e.toString()}',
    );
  }
}

ApiException _handleDioError(DioException error) {
  switch (error.type) {
    case DioExceptionType.connectionTimeout:
      return ApiException(
        statusCode: -1,
        message: 'Connection timeout. Please try again later.',
      );
    case DioExceptionType.sendTimeout:
      return ApiException(
        statusCode: -2,
        message: 'Request send timeout. Please try again later.',
      );
    case DioExceptionType.receiveTimeout:
      return ApiException(
        statusCode: -3,
        message: 'Response receive timeout. Please try again later.',
      );
    case DioExceptionType.badResponse:
      try {
        return ApiException(
          statusCode: error.response?.statusCode ?? 501,
          message:
              error.response?.data['message'] as String? ??
              'Bad response from server.',
        );
      } catch (e) {
        return ApiException(
          statusCode: error.response?.statusCode ?? 501,
          message: error.response?.statusMessage ?? 'Bad response from server.',
        );
      }
    case DioExceptionType.cancel:
      return ApiException(
        statusCode: -4,
        message: 'Request was cancelled. Please try again later.',
      );
    case DioExceptionType.unknown:
    default:
      return ApiException(
        statusCode: -5,
        message: 'An unknown error occurred. Please try again later.',
      );
  }
}
