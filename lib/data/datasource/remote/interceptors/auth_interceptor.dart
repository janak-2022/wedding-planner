import 'package:dio/dio.dart';
import 'package:perfect_wedding_planner/index.dart';

class AuthInterceptor extends Interceptor {
  AuthInterceptor(this._preference);

  final PreferenceManager _preference;

  @override
  void onRequest(
    RequestOptions options,
    RequestInterceptorHandler handler,
  ) async {
    if (options.uri.toString().contains(options.baseUrl)) {
      final token = await _preference.getToken();
      if (token.isNotEmpty) {
        options.headers['Authorization'] = 'Bearer $token';
      }

      options.contentType = Headers.jsonContentType;
    }

    handler.next(options);
  }

  @override
  void onError(DioException err, ErrorInterceptorHandler handler) {
    // Handle 401 errors (unauthorized)
    if (err.response?.statusCode == 401) {
      // TODO: Implement token refresh or logout logic
    }

    handler.next(err);
  }
}
