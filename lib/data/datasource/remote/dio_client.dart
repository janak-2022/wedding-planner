import 'package:dio/dio.dart';
import 'package:perfect_wedding_planner/index.dart';
import 'package:pretty_dio_logger/pretty_dio_logger.dart';

class DioClient {
  DioClient(this.authInterceptor);

  final AuthInterceptor authInterceptor;
  Dio getDioClient() {
    final timeout = ekEnv == Flavour.dev.value ? 60 : 120;

    final dio = Dio(
      BaseOptions(
        connectTimeout: Duration(seconds: timeout),
        receiveTimeout: Duration(seconds: timeout),
        sendTimeout: Duration(seconds: timeout),
        contentType: Headers.jsonContentType,
        validateStatus: (status) {
          return status != null && status >= 200 && status < 300;
        },
      ),
    );

    dio.interceptors.add(
      InterceptorsWrapper(
        onRequest: (options, handler) {
          final data = options.data;
          if (data != null && data is! FormData) {
            try {
              if (data is! Map && data is! List && data.toJson is Function) {
                options.data = data.toJson();
              }
            } catch (_) {}
          }
          handler.next(options);
        },
        onError: (DioException error, ErrorInterceptorHandler handler) {
          switch (error.type) {
            case DioExceptionType.connectionTimeout:
            case DioExceptionType.sendTimeout:
            case DioExceptionType.receiveTimeout:
              error = DioException(
                requestOptions: error.requestOptions,
                error: 'Connection timeout. Please check your internet connection.',
                type: error.type,
              );
              break;
            case DioExceptionType.badResponse:
              switch (error.response?.statusCode) {
                case 400:
                  error = DioException(
                    requestOptions: error.requestOptions,
                    error: 'Bad request. Please check your input.',
                    type: error.type,
                    response: error.response,
                  );
                  break;
                case 401:
                  error = DioException(
                    requestOptions: error.requestOptions,
                    error: 'Unauthorized. Please login again.',
                    type: error.type,
                    response: error.response,
                  );
                  break;
                case 403:
                  error = DioException(
                    requestOptions: error.requestOptions,
                    error: 'Forbidden. You don\'t have permission to access this resource.',
                    type: error.type,
                    response: error.response,
                  );
                  break;
                case 404:
                  error = DioException(
                    requestOptions: error.requestOptions,
                    error: 'Resource not found.',
                    type: error.type,
                    response: error.response,
                  );
                  break;
                case 500:
                  error = DioException(
                    requestOptions: error.requestOptions,
                    error: 'Internal server error. Please try again later.',
                    type: error.type,
                    response: error.response,
                  );
                  break;
              }
              break;
            case DioExceptionType.cancel:
              error = DioException(
                requestOptions: error.requestOptions,
                error: 'Request cancelled.',
                type: error.type,
              );
              break;
            default:
              error = DioException(
                requestOptions: error.requestOptions,
                error: 'Something went wrong. Please try again later.',
                type: error.type,
              );
          }
          return handler.next(error);
        },
      ),
    );

    dio.interceptors.add(authInterceptor);

    dio.interceptors.add(
      PrettyDioLogger(
        requestBody: true,
        responseBody: true,
        enabled: flavour != Flavour.prod,
        logPrint: logger.fine,
      ),
    );

    return dio;
  }
}
