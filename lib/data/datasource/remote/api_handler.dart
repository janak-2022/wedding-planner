import 'package:dio/dio.dart';
import 'package:perfect_wedding_planner/index.dart';
import 'package:retrofit/dio.dart';

Future<T> request<T>(
  NetworkInfo networkInfo,
  Future<HttpResponse<T>> Function() call,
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
    //LoggerHelper.getLogger(WeddingPlannerApp).severe('DioException', e, st);
    throw ApiException.fromDioError(e);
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
