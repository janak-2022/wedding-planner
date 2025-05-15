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
    // Handle Dio-specific exceptions
    //LoggerHelper.getLogger().severe('DioException', e, st);
    throw _handleDioError(e);
  } on ApiException catch (e, st) {
    LoggerHelper.getLogger(WeddingPlannerApp).severe('ApiException', e, st);
    // Re-throw ApiException to allow higher-level handling
    rethrow;
  } catch (e, st) {
    LoggerHelper.getLogger(WeddingPlannerApp).severe('Catch', e, st);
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
    case DioExceptionType.sendTimeout:
    case DioExceptionType.receiveTimeout:
      return ApiException(
        statusCode: -3,
        message: error.error.cast<String>() ?? '',
      );
    case DioExceptionType.badResponse:
      return ApiException(
        statusCode: error.response?.statusCode ?? -1,
        message: error.response?.statusMessage ?? '',
      );
    case DioExceptionType.cancel:
      return ApiException(
        statusCode: -4,
        message: error.error.cast<String>() ?? '',
      );
    default:
      return ApiException(
        statusCode: -5,
        message: error.error.cast<String>() ?? '',
      );
  }
}
