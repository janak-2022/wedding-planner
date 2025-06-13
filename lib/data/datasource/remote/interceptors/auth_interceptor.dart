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
      final id = await (await _preference.getWedding())?.id ?? '';

      if (token.isNotEmpty) {
        options.headers['Authorization'] = 'Bearer $token';
      }

      options.contentType = Headers.jsonContentType;

      if (options.path.contains(pkWId) && id.isNotEmpty) {
        options.path = options.path.replaceAll(pkWId, id);
      }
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
