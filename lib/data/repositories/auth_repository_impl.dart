import 'package:dartz/dartz.dart';
import 'package:perfect_wedding_planner/index.dart';

class AuthRepositoryImpl implements AuthRepository {
  AuthRepositoryImpl(this._dataSource);

  final AuthDataSource _dataSource;

  @override
  ResultFuture<InitialData> authenticated() async {
    try {
      return Right(await _dataSource.authenticated());
    } on CacheException catch (e) {
      return Left(Failure.fromCacheException(e));
    }
  }

  @override
  ResultFuture<InitialData> setIntroduction() async {
    try {
      return Right(await _dataSource.setIntroCompleted());
    } on CacheException catch (e) {
      return Left(Failure.fromCacheException(e));
    }
  }

  @override
  ResultFuture<InitialData> setLanguageAndCurrency(
    LanguageAndCurrency params,
  ) async {
    try {
      return Right(await _dataSource.setLanguageAndCurrency(params));
    } on CacheException catch (e) {
      return Left(Failure.fromCacheException(e));
    }
  }

  @override
  ResultFuture<LanguageAndCurrency> getLanguageAndCurrency() async {
    try {
      return Right(await _dataSource.getLanguageAndCurrency());
    } on CacheException catch (e) {
      return Left(Failure.fromCacheException(e));
    }
  }

  @override
  Future<LoginParams> getLoginParams() async {
    return await _dataSource.getLoginParams();
  }

  @override
  ResultFuture<BaseResponse> login(LoginParams params) async {
    try {
      final result = await _dataSource.login(params);
      return Right(result);
    } on ApiException catch (e) {
      return Left(Failure.fromApiException(e));
    } on NetworkException catch (e) {
      return Left(Failure.fromNetworkException(e));
    }
  }

  @override
  ResultFuture<BaseResponse> signup(RegisterParams params) async {
    try {
      final result = await _dataSource.signup(params);
      return Right(result);
    } on ApiException catch (e) {
      return Left(Failure.fromApiException(e));
    } on NetworkException catch (e) {
      return Left(Failure.fromNetworkException(e));
    }
  }

  @override
  ResultFuture<BaseResponse> socialLogin(SocialParams params) async {
    try {
      final result = await _dataSource.socialLogin(params);
      return Right(result);
    } on ApiException catch (e) {
      return Left(Failure.fromApiException(e));
    } on NetworkException catch (e) {
      return Left(Failure.fromNetworkException(e));
    }
  }

  @override
  ResultFuture<BaseResponse> socialSignup(VerificationParams params) async {
    try {
      final result = await _dataSource.socialSignup(params);
      return Right(result);
    } on ApiException catch (e) {
      return Left(Failure.fromApiException(e));
    } on NetworkException catch (e) {
      return Left(Failure.fromNetworkException(e));
    }
  }

  @override
  ResultFuture<BaseResponse> resendCode(VerificationParams params) async {
    try {
      final result = await _dataSource.resendCode(params);
      return Right(result);
    } on ApiException catch (e) {
      return Left(Failure.fromApiException(e));
    } on NetworkException catch (e) {
      return Left(Failure.fromNetworkException(e));
    }
  }

  @override
  ResultFuture<BaseResponse> verifyCode(VerificationParams params) async {
    try {
      final result = await _dataSource.verifyCode(params);
      return Right(result);
    } on ApiException catch (e) {
      return Left(Failure.fromApiException(e));
    } on NetworkException catch (e) {
      return Left(Failure.fromNetworkException(e));
    }
  }

  @override
  ResultFuture<GenericResponse<VerificationData>> validateCode(
    VerificationParams params,
  ) async {
    try {
      final result = await _dataSource.validateCode(params);
      return Right(result);
    } on ApiException catch (e) {
      return Left(Failure.fromApiException(e));
    } on NetworkException catch (e) {
      return Left(Failure.fromNetworkException(e));
    }
  }
}
