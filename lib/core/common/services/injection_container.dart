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
    ..registerLazySingleton<LocaleCubit>(() => LocaleCubit());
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
    ..registerLazySingleton(() => GetProfileUC(sl()));
}

void _diPresentations() {}
