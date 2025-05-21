import 'package:dio/dio.dart';
import 'package:get_it/get_it.dart';
import 'package:perfect_wedding_planner/index.dart';
import 'package:shared_preferences/shared_preferences.dart';

final sl = GetIt.instance;

void di() {
  sl.allowReassignment = true;
  _diCore();
  _diDataSources();
  _diRepositories();
  _diUseCases();
  _diPresentations();
}

void _diCore() {
  sl
    ..registerLazySingleton<NetworkInfo>(() => NetworkInfoImpl())
    ..registerLazySingleton(() => AuthInterceptor(sl()))
    ..registerLazySingleton(() => LoggingInterceptor())
    ..registerLazySingleton<Dio>(() => DioClient(sl(), sl()).getDioClient())
    ..registerLazySingleton<RetrofitService>(
      () => RetrofitService(sl(), baseUrl: baseUrl),
    )
    ..registerLazySingleton(SharedPreferencesAsync.new)
    ..registerLazySingleton<PreferenceManager>(() => PreferenceManager(sl()))
    ..registerLazySingleton<AppLocalization>(() => AppLocalization(sl()))
    ..registerLazySingleton<English>(() => English())
    ..registerLazySingleton<German>(() => German())
    ..registerLazySingleton<LocaleCubit>(() => LocaleCubit(sl()));
}

void registerThemeCubit(ThemeCubit cubit) {
  sl.registerLazySingleton(() => cubit);
}

void _diDataSources() {
  sl
    ..registerLazySingleton<AuthDataSource>(
      () => AuthDataSourceImpl(sl(), sl(), sl()),
    )
    ..registerLazySingleton<ProfileDataSource>(
      () => ProfileDataSourceImpl(sl(), sl(), sl()),
    );
}

void _diRepositories() {
  sl
    ..registerLazySingleton<AuthRepository>(() => AuthRepositoryImpl(sl()))
    ..registerLazySingleton<ProfileRepository>(
      () => ProfileRepositoryImpl(sl()),
    );
}

void _diUseCases() {
  sl
    ..registerLazySingleton(() => AuthUC(sl()))
    ..registerLazySingleton(() => LoginUC(sl()))
    ..registerLazySingleton(() => SignupUC(sl()))
    ..registerLazySingleton(() => GetProfileUC(sl()))
    ..registerLazySingleton(() => LogoutUC(sl()))
    ..registerLazySingleton(() => SetLanguageCurrencyUC(sl()))
    ..registerLazySingleton(() => SetIntroductionUseCase(sl()))
    ..registerLazySingleton(() => ResendCodeUC(sl()))
    ..registerLazySingleton(() => VerifyCodeUC(sl()));
}

void _diPresentations() {
  sl
    ..registerLazySingleton(() => AuthCubit(sl(), sl()))
    ..registerFactory(() => LandingCubit(sl()))
    ..registerFactory(() => CurrencyCubit(sl()))
    ..registerLazySingleton(() => RegisterCubit(sl(), sl(), sl()))
    ..registerLazySingleton(() => ProfileCubit(sl(), sl()))
    ..registerLazySingleton(() => QuestionnaireCubit());

  sl
    ..registerFactory(SplashScreen.new)
    ..registerFactory(LoginScreen.new)
    ..registerFactory(LandingScreen.new)
    ..registerFactory(CurrencyScreen.new)
    ..registerFactory(RegisterScreen.new)
    ..registerFactory(PhoneNumberScreen.new)
    ..registerFactory(PhoneVerifyScreen.new)
    ..registerFactory(ProfileScreen.new)
    ..registerFactory(QuestionnaireScreen.new);
}
