import 'package:dio/dio.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:perfect_wedding_planner/index.dart';

class AuthInterceptor extends Interceptor {
  AuthInterceptor(this._preference);

  final PreferenceManager _preference;

  @override
  void onRequest(options, handler) async {
    if (options.uri.toString().contains(options.baseUrl)) {
      final token = await _preference.getToken();
      final language = await _preference.getLanguage();
      final id = await (await _preference.getWedding())?.id ?? '';

      if (token.isNotEmpty) {
        options.headers['Authorization'] = 'Bearer $token';
      }

      if (language.isNotEmpty) {
        options.headers['Accept-Language'] = language;
      }

      options.contentType = Headers.jsonContentType;

      if (options.path.contains(pkWId) && id.isNotEmpty) {
        options.path = options.path.replaceAll(pkWId, id);
      }
    }

    super.onRequest(options, handler);
  }

  @override
  Future<void> onError(error, handler) async {
    if (error.response?.statusCode == 401) {
      final context = SnackBarHelper.instance.key.currentContext;
      if (context != null) {
        await _preference.logout();
        await context.read<ProfileCubit>().onPerformLogout(context);
      }
    }
    super.onError(error, handler);
  }

  @override
  Future<void> onResponse(response, handler) async {
    try {
      final data = BaseResponse.fromJson(response.data as Map<String, dynamic>);
      if (data.gamification.isNotEmpty) {
        for (final gamification in data.gamification) {
          await showGamificationAlert(data: gamification);
        }
        super.onResponse(response, handler);
      } else {
        super.onResponse(response, handler);
      }
    } catch (e) {
      logger.severe('Failed to parse response into Model: $e');
      super.onResponse(response, handler);
    }
  }
}
