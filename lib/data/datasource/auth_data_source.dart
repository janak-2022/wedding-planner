import 'package:perfect_wedding_planner/index.dart';

abstract interface class AuthDataSource {
  const AuthDataSource();

  Future<InitialData> authenticated();

  Future<InitialData> setIntroCompleted();

  Future<InitialData> setLanguageAndCurrency(LanguageAndCurrency params);

  Future<GenericResponse<UserProfile>> login(LoginParams params);

  Future<GenericResponse<UserProfile>> signup(RegisterParams params);

  Future<BaseResponse> resendCode(VerificationParams params);

  Future<BaseResponse> verifyCode(VerificationParams params);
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
  Future<InitialData> setIntroCompleted() async {
    try {
      await _preference.setIntroduction(true);
      return _preference.isAuthenticated();
    } on CacheException {
      rethrow;
    }
  }

  @override
  Future<InitialData> setLanguageAndCurrency(LanguageAndCurrency params) async {
    try {
      await _preference.setCurrency(params.currency.currencyCode);
      await _preference.setLanguage(params.language.languageCode);

      return _preference.isAuthenticated();
    } on CacheException {
      rethrow;
    }
  }

  @override
  Future<InitialData> authenticated() async {
    try {
      return await _preference.isAuthenticated();
    } on CacheException {
      rethrow;
    }
  }

  @override
  Future<GenericResponse<UserProfile>> login(LoginParams params) async {
    try {
      final response = await request<GenericResponse<UserProfile>>(
        _networkInfo,
        () => _retrofitService.login(params),
      );

      await _preference.setToken(response.token);

      return response;
    } on ApiException {
      rethrow;
    } on NetworkException {
      rethrow;
    }
  }

  @override
  Future<GenericResponse<UserProfile>> signup(RegisterParams params) async {
    try {
      final language = await _preference.getLanguage();
      final currency = await _preference.getCurrency();

      final body = params.copyWith(language: language, currency: currency);

      final response = await request<GenericResponse<UserProfile>>(
        _networkInfo,
        () => _retrofitService.signup(body),
      );

      await _preference.setToken(response.token);

      return response;
    } on ApiException {
      rethrow;
    } on NetworkException {
      rethrow;
    }
  }

  @override
  Future<BaseResponse> resendCode(VerificationParams params) async {
    try {
      final response = await request<BaseResponse>(_networkInfo, () {
        return _retrofitService.resendCode(params);
      });

      return response;
    } on ApiException {
      rethrow;
    } on NetworkException {
      rethrow;
    }
  }

  @override
  Future<BaseResponse> verifyCode(VerificationParams params) async {
    try {
      final response = await request<BaseResponse>(_networkInfo, () {
        return _retrofitService.verifyCode(params);
      });

      return response;
    } on ApiException {
      rethrow;
    } on NetworkException {
      rethrow;
    }
  }
}
