import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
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
    ..registerLazySingleton<LocaleCubit>(() => LocaleCubit(sl()))
    ..registerLazySingleton<RecentSearchHelper>(() => RecentSearchHelper(sl()));
}

ThemeCubit registerThemeCubit(BuildContext context) {
  final cubit = ThemeCubit(context);
  sl.registerLazySingleton(() => cubit);
  return cubit;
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
    ..registerLazySingleton<AccommodationDataSource>(
      () => AccommodationDataSourceImpl(sl(), sl()),
    )
    ..registerLazySingleton<EventDataSource>(
      () => EventDataSourceImpl(sl(), sl()),
    )
    ..registerLazySingleton<MenuDataSource>(
      () => MenuDataSourceImpl(sl(), sl()),
    )
    ..registerLazySingleton<RelationshipDataSource>(
      () => RelationshipDataSourceImpl(sl(), sl()),
    )
    ..registerLazySingleton<TableDataSource>(
      () => TableDataSourceImpl(sl(), sl()),
    )
    ..registerLazySingleton<TagDataSource>(() => TagDataSourceImpl(sl(), sl()))
    ..registerLazySingleton<GuestDataSource>(
      () => GuestDataSourceImpl(sl(), sl()),
    )
    ..registerLazySingleton<CategoryDataSource>(
      () => CategoryDataSourceImpl(sl(), sl()),
    )
    ..registerLazySingleton<ChecklistDataSource>(
      () => ChecklistDataSourceImpl(sl(), sl()),
    )
    ..registerLazySingleton<BudgetDataSource>(
      () => BudgetDataSourceImpl(sl(), sl()),
    )
    ..registerLazySingleton<AttachmentDataSource>(
      () => AttachmentDataSourceImpl(sl(), sl()),
    )
    ..registerLazySingleton<ImportExportDataSource>(
      () => ImportExportDataSourceImpl(sl(), sl()),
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
    ..registerLazySingleton<AccommodationRepository>(
      () => AccommodationRepositoryImpl(sl()),
    )
    ..registerLazySingleton<EventRepository>(() => EventRepositoryImpl(sl()))
    ..registerLazySingleton<MenuRepository>(() => MenuRepositoryImpl(sl()))
    ..registerLazySingleton<RelationshipRepository>(
      () => RelationshipRepositoryImpl(sl()),
    )
    ..registerLazySingleton<TableRepository>(() => TableRepositoryImpl(sl()))
    ..registerLazySingleton<TagRepository>(() => TagRepositoryImpl(sl()))
    ..registerLazySingleton<GuestRepository>(() => GuestRepositoryImpl(sl()))
    ..registerLazySingleton<CategoryRepository>(
      () => CategoryRepositoryImpl(sl()),
    )
    ..registerLazySingleton<ChecklistRepository>(
      () => ChecklistRepositoryImpl(sl()),
    )
    ..registerLazySingleton<BudgetRepository>(() => BudgetRepositoryImpl(sl()))
    ..registerLazySingleton<AttachmentRepository>(
      () => AttachmentRepositoryImpl(sl()),
    )
    ..registerLazySingleton<ImportExportRepository>(
      () => ImportExportRepositoryImpl(sl()),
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
    ..registerLazySingleton(() => SetIntroductionUC(sl()))
    ..registerLazySingleton(() => ResendCodeUC(sl()))
    ..registerLazySingleton(() => VerifyCodeUC(sl()))
    ..registerLazySingleton(() => ValidateCodeUC(sl()))
    ..registerLazySingleton(() => ForgotPasswordUC(sl()))
    ..registerLazySingleton(() => ResetPasswordUC(sl()))
    ..registerLazySingleton(() => CreateWeddingUC(sl()))
    ..registerLazySingleton(() => GetTablesUC(sl()))
    ..registerLazySingleton(() => CreateTableUC(sl()))
    ..registerLazySingleton(() => UpdateTableUC(sl()))
    ..registerLazySingleton(() => GetMenusUC(sl()))
    ..registerLazySingleton(() => CreateMenuUC(sl()))
    ..registerLazySingleton(() => UpdateMenuUC(sl()))
    ..registerLazySingleton(() => GetEventsUC(sl()))
    ..registerLazySingleton(() => CreateEventUC(sl()))
    ..registerLazySingleton(() => UpdateEventUC(sl()))
    ..registerLazySingleton(() => GetRelationshipsUC(sl()))
    ..registerLazySingleton(() => CreateRelationshipUC(sl()))
    ..registerLazySingleton(() => UpdateRelationshipUC(sl()))
    ..registerLazySingleton(() => GetAccommodationsUC(sl()))
    ..registerLazySingleton(() => CreateAccommodationUC(sl()))
    ..registerLazySingleton(() => UpdateAccommodationUC(sl()))
    ..registerLazySingleton(() => GetTagsUC(sl()))
    ..registerLazySingleton(() => CreateTagUC(sl()))
    ..registerLazySingleton(() => UpdateTagUC(sl()))
    ..registerLazySingleton(() => WeddingUsersUC(sl()))
    ..registerLazySingleton(() => GetCategoryUC(sl()))
    ..registerLazySingleton(() => CreateCategoryUC(sl()))
    ..registerLazySingleton(() => DeleteCategoryUC(sl()))
    ..registerLazySingleton(() => UpdateCategoryUC(sl()))
    ..registerLazySingleton(() => DeleteAttachmentUC(sl()))
    ..registerLazySingleton(() => ExportUC(sl()))
    // Guests
    ..registerLazySingleton(() => GetGuestsUC(sl()))
    ..registerLazySingleton(() => CreateGuestUC(sl()))
    ..registerLazySingleton(() => UpdateGuestUC(sl()))
    ..registerLazySingleton(() => DeleteGuestUC(sl()))
    ..registerLazySingleton(() => GetGuestUC(sl()))
    ..registerLazySingleton(() => MoveGuestsUC(sl()))
    ..registerLazySingleton(() => DeleteGuestsUC(sl()))
    ..registerLazySingleton(() => GetGuestAnalyticsUC(sl()))
    // Checklist
    ..registerLazySingleton(() => GetChecklistsUC(sl()))
    ..registerLazySingleton(() => CreateChecklistUC(sl()))
    ..registerLazySingleton(() => UpdateChecklistUC(sl()))
    ..registerLazySingleton(() => DeleteChecklistUC(sl()))
    ..registerLazySingleton(() => GetChecklistUC(sl()))
    ..registerLazySingleton(() => MoveChecklistsUC(sl()))
    ..registerLazySingleton(() => DeleteChecklistsUC(sl()))
    ..registerLazySingleton(() => SearchGuestUC(sl()))
    ..registerLazySingleton(() => GetChecklistAnalyticsUC(sl()))
    ..registerLazySingleton(() => SearchChecklistUC(sl()))
    //Budget
    ..registerLazySingleton(() => CreateExpanseUC(sl()))
    ..registerLazySingleton(() => GetBudgetDetailsUC(sl()))
    ..registerLazySingleton(() => GetBudgetAnalyticsUC(sl()))
    ..registerLazySingleton(() => GetBudgetsUC(sl()));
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
    ..registerFactory(() => ChecklistCubit(sl(), sl(), sl(), sl()))
    ..registerFactory(() => GuestsCubit(sl(), sl(), sl(), sl()))
    ..registerFactory(() => CreateGuestCubit(sl(), sl(), sl(), sl(), sl()))
    ..registerFactory(() => AnalyticsCubit(sl(), sl()))..registerFactory(() =>
      BudgetCubit(sl()))..registerFactory(() =>
      SupplierCubit())..registerFactory(() =>
      CreateExpenseCubit(sl(), sl()))
    ..registerFactory(() => AnalyticsCubit(sl(), sl(), sl()))
    ..registerFactory(() => BudgetCubit())
    ..registerFactory(() => SupplierCubit())
    ..registerFactory(() => BudgetCubit())
    ..registerFactory(() => CreateExpenseCubit(sl(), sl()))
    ..registerFactory(() => CreateCategoryCubit(sl(), sl(), sl()))
    ..registerFactory(() => CreateChecklistCubit(sl(), sl(), sl(), sl(), sl()))
    ..registerFactory(() => GuestSearchCubit(sl(), sl()))
    ..registerFactory(() => SearchChecklistCubit(sl(), sl()))
    ..registerLazySingleton(() => CategoriesCubit(sl()))
    ..registerLazySingleton(() => TableCubit(sl(), sl(), sl()))
    ..registerLazySingleton(() => MenuCubit(sl(), sl(), sl()))
    ..registerLazySingleton(() => EventCubit(sl(), sl(), sl()))
    ..registerLazySingleton(() => RelationshipCubit(sl(), sl(), sl()))
    ..registerLazySingleton(() => AccommodationCubit(sl(), sl(), sl()))
    ..registerLazySingleton(() => TagCubit(sl(), sl(), sl()))
    ..registerLazySingleton(() => UsersCubit(sl()))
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
    ..registerLazySingleton(CreateGuestScreen.new)
    ..registerLazySingleton(GuestAnalyticsScreen.new)
    ..registerLazySingleton(ChecklistAnalyticsScreen.new)
    ..registerLazySingleton(BudgetAnalyticsScreen.new)
    ..registerLazySingleton(BudgetScreen.new)
    ..registerLazySingleton(SupplierScreen.new)
    ..registerLazySingleton(ProfileScreen.new)
    ..registerLazySingleton(ImageViewScreen.new)
    ..registerLazySingleton(CreateChecklistScreen.new)
    ..registerLazySingleton(CategoriesScreen.new)
    ..registerLazySingleton(CreateCategoryScreen.new)
    ..registerLazySingleton(BudgetScreen.new)
    ..registerLazySingleton(CreateExpenseScreen.new)
    ..registerLazySingleton(GuestSearchScreen.new)
    ..registerLazySingleton(SearchChecklistScreen.new);
}
