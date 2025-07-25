import 'package:perfect_wedding_planner/index.dart';

abstract interface class AuthDataSource {
  const AuthDataSource();

  Future<InitialData> authenticated();

  Future<InitialData> setIntroCompleted();

  Future<InitialData> setLanguageAndCurrency(LanguageAndCurrency params);

  Future<LanguageAndCurrency> getLanguageAndCurrency();

  Future<LoginParams> getLoginParams();

  Future<BaseResponse> login(LoginParams params);

  Future<BaseResponse> signup(RegisterParams params);

  Future<BaseResponse> socialLogin(SocialParams params);

  Future<BaseResponse> socialSignup(VerificationParams params);

  Future<BaseResponse> resendCode(VerificationParams params);

  Future<BaseResponse> verifyCode(VerificationParams params);

  Future<GenericResponse<VerificationData>> validateCode(
    VerificationParams params,
  );
}

class AuthDataSourceImpl implements AuthDataSource {
  AuthDataSourceImpl(
    this._networkInfo,
    this._preference,
    this._apis,
  );

  final NetworkInfo _networkInfo;
  final PreferenceManager _preference;
  final AuthService _apis;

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
  Future<LanguageAndCurrency> getLanguageAndCurrency() async {
    try {
      final language = await _preference.getLanguage();
      final currency = await _preference.getCurrency();

      return LanguageAndCurrency(
        language: Language.fromKey(language),
        currency: Currency.fromKey(currency),
      );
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
  Future<LoginParams> getLoginParams() async {
    return await _preference.getLoginParams();
  }

  @override
  Future<BaseResponse> login(LoginParams params) async {
    try {
      final response = await request<BaseResponse>(
        _networkInfo,
        () => _apis.login(params),
      );

      _preference.setLoginParams(
        params.copyWith(
          countryDialCode: params.countryDialCode?.replaceAll('+', ''),
          inviteCode: null,
        ),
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
  Future<BaseResponse> signup(RegisterParams params) async {
    try {
      final language = await _preference.getLanguage();
      final currency = await _preference.getCurrency();

      final body = params.copyWith(language: language, currency: currency);

      final response = await request<BaseResponse>(
        _networkInfo,
        () => _apis.signup(body),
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
  Future<BaseResponse> socialLogin(SocialParams params) async {
    try {
      final language = await _preference.getLanguage();
      final currency = await _preference.getCurrency();

      final body = params.copyWith(language: language, currency: currency);

      final response = await request<BaseResponse>(
        _networkInfo,
        () => _apis.socialLogin(body),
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
  Future<BaseResponse> socialSignup(VerificationParams params) async {
    try {
      final response = await request<BaseResponse>(
        _networkInfo,
        () => _apis.socialSignup(params),
      );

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
        return _apis.resendCode(params);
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
        return _apis.verifyCode(params);
      });

      await _preference.setToken(response.token);

      return response;
    } on ApiException {
      rethrow;
    } on NetworkException {
      rethrow;
    }
  }

  @override
  Future<GenericResponse<VerificationData>> validateCode(
    VerificationParams params,
  ) async {
    try {
      final response = await request<GenericResponse<VerificationData>>(
        _networkInfo,
        () => _apis.validateCode(params),
      );

      await _preference.setToken(response.token);

      return response;
    } on ApiException {
      rethrow;
    } on NetworkException {
      rethrow;
    }
  }
}
