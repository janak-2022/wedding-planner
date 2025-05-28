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
    )
    ..registerLazySingleton<PasswordDataSource>(
      () => PasswordDataSourceImpl(sl(), sl()),
    )
    ..registerLazySingleton<WeddingDataSource>(
      () => WeddingDataSourceImpl(sl(), sl(), sl()),
    )
    ..registerLazySingleton<DropDownDataSource>(
      () => DropDownDataSourceImpl(sl(), sl(), sl()),
    );
}

void _diRepositories() {
  sl
    ..registerLazySingleton<AuthRepository>(() => AuthRepositoryImpl(sl()))
    ..registerLazySingleton<ProfileRepository>(
      () => ProfileRepositoryImpl(sl()),
    )
    ..registerLazySingleton<PasswordRepository>(
      () => PasswordRepositoryImpl(sl()),
    )
    ..registerLazySingleton<WeddingRepository>(
      () => WeddingRepositoryImpl(sl()),
    )
    ..registerLazySingleton<DropdownRepository>(
      () => DropdownRepositoryImpl(sl()),
    );
}

void _diUseCases() {
  sl
    ..registerLazySingleton(() => AuthUC(sl()))
    ..registerLazySingleton(() => LoginUC(sl()))
    ..registerLazySingleton(() => SignupUC(sl()))
    ..registerLazySingleton(() => GetProfileUC(sl()))
    ..registerLazySingleton(() => GetLocalProfileUC(sl()))
    ..registerLazySingleton(() => LogoutUC(sl()))
    ..registerLazySingleton(() => SetLanguageCurrencyUC(sl()))
    ..registerLazySingleton(() => SetIntroductionUseCase(sl()))
    ..registerLazySingleton(() => ResendCodeUC(sl()))
    ..registerLazySingleton(() => VerifyCodeUC(sl()))
    ..registerLazySingleton(() => ValidateCodeUC(sl()))
    ..registerLazySingleton(() => ForgotPasswordUC(sl()))
    ..registerLazySingleton(() => ResetPasswordUC(sl()))
    ..registerLazySingleton(() => CreateWeddingUC(sl()))
    ..registerLazySingleton(() => GetTablesUseCase(sl()))
    ..registerLazySingleton(() => GetTagsUseCase(sl()))
    ..registerLazySingleton(() => GetAccommodationsUseCase(sl()))
    ..registerLazySingleton(() => GetEventsUseCase(sl()))
    ..registerLazySingleton(() => GetMenusUseCase(sl()))
    ..registerLazySingleton(() => GetRelationshipsUseCase(sl()));
}

void _diPresentations() {
  sl
    ..registerLazySingleton(() => AuthCubit(sl(), sl()))
    ..registerFactory(() => LandingCubit(sl()))
    ..registerFactory(() => CurrencyCubit(sl()))
    ..registerFactory(() => RegisterCubit())
    ..registerFactory(() => PhoneCubit(sl(), sl(), sl(), sl(), sl()))
    ..registerFactory(() => PasswordCubit(sl()))
    ..registerFactory(() => OnboardingQuestionsCubit(sl()))
    ..registerFactory(() => HomeCubit())
    ..registerFactory(() => ChecklistCubit())
    ..registerFactory(() => GuestsCubit())
    ..registerFactory(() => BudgetCubit())
    ..registerFactory(() => SupplierCubit())
    ..registerLazySingleton(
      () => DropDownCubit(sl(), sl(), sl(), sl(), sl(), sl()),
    )
    ..registerLazySingleton(() => ProfileCubit(sl(), sl(), sl()));

  sl
    ..registerLazySingleton(SplashScreen.new)
    ..registerLazySingleton(LoginScreen.new)
    ..registerLazySingleton(LandingScreen.new)
    ..registerLazySingleton(CurrencyScreen.new)
    ..registerLazySingleton(RegisterScreen.new)
    ..registerLazySingleton(PhoneNumberScreen.new)
    ..registerLazySingleton(PhoneVerifyScreen.new)
    ..registerLazySingleton(ResetPasswordScreen.new)
    ..registerLazySingleton(OnboardingQuestionsScreen.new)
    ..registerLazySingleton(HomeScreen.new)
    ..registerLazySingleton(ChecklistScreen.new)
    ..registerLazySingleton(GuestsScreen.new)
    ..registerLazySingleton(() => CreateGuestScreen())
    ..registerLazySingleton(() => CreateGuestCubit())
    ..registerLazySingleton(BudgetScreen.new)
    ..registerLazySingleton(SupplierScreen.new)
    ..registerLazySingleton(ProfileScreen.new);
}
