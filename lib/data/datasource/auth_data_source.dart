import 'package:perfect_wedding_planner/index.dart';

abstract interface class AuthDataSource {
  const AuthDataSource();

  Future<bool> authenticated();

  Future<GenericResponse<UserProfile>> login(LoginParams params);
}

class AuthDataSourceImpl implements AuthDataSource {
  AuthDataSourceImpl(
    this._networkInfo,
    this._preference,
    this._retrofitService,
  );

  final NetworkInfo _networkInfo;
  final PreferenceManager _preference;
  final RetrofitService _retrofitService;

  @override
  Future<bool> authenticated() async {
    try {
      return await _preference.isAuthenticated();
    } catch (error) {
      throw CacheException(message: error.toString());
    }
  }

  @override
  Future<GenericResponse<UserProfile>> login(LoginParams params) async {
    try {
      final response = await request<UserProfile>(_networkInfo, () {
        return _retrofitService.login(params);
      });

      await _preference.setToken(response.token);

      return response;
    } on ApiException {
      rethrow;
    } on NetworkException {
      rethrow;
    }
  }
}
