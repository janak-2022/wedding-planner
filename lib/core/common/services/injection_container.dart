import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:get_it/get_it.dart';
import 'package:perfect_wedding_planner/index.dart';
import 'package:shared_preferences/shared_preferences.dart';

final sl = GetIt.instance;

Future<void> di() async {
  sl.allowReassignment = true;

  _diCore();
  _diDataSources();
  _diRepositories();
  _diUseCases();
  _diPresentations();

  await sl.allReady();
}

// Generic registration methods
void _registerSingleton<T extends Object>(T Function() factory) {
  sl.registerLazySingleton<T>(factory);
}

void _registerFactory<T extends Object>(T Function() factory) {
  sl.registerFactory<T>(factory);
}

void _diCore() {
  _registerSingleton<NetworkInfo>(() => NetworkInfoImpl());
  _registerSingleton<IapService>(() => IapServiceImpl());
  _registerSingleton(() => AuthInterceptor(sl()));
  _registerSingleton<Dio>(() => DioClient(sl()).getDioClient());
  _registerSingleton(SharedPreferencesAsync.new);
  _registerSingleton<PreferenceManager>(() => PreferenceManager(sl()));
  _registerSingleton<AppLocalization>(() => AppLocalization(sl()));
  _registerSingleton<English>(English.new);
  _registerSingleton<French>(French.new);
  _registerSingleton<German>(German.new);
  _registerSingleton<Spanish>(Spanish.new);
  _registerSingleton<Dutch>(Dutch.new);
  _registerSingleton<Italian>(Italian.new);
  _registerSingleton<Russian>(Russian.new);
  _registerSingleton<LocaleCubit>(() => LocaleCubit(sl()));
  _registerSingleton(() => RecentSearchHelper(sl()));
  _registerSingleton(() => RouterStateNotifier());
  _registerSingleton(() => AppLinkService(sl()));
  _registerSingleton(() => SocialAuthManager());
  //Services
  _registerSingleton(() => AuthService(sl(), baseUrl: baseUrl));
  _registerSingleton(() => HomeService(sl(), baseUrl: baseUrl));
  _registerSingleton(() => BudgetService(sl(), baseUrl: baseUrl));
  _registerSingleton(() => ChecklistService(sl(), baseUrl: baseUrl));
  _registerSingleton(() => GuestService(sl(), baseUrl: baseUrl));
  _registerSingleton(() => SupplierService(sl(), baseUrl: baseUrl));
  _registerSingleton(() => TimetableService(sl(), baseUrl: baseUrl));
  _registerSingleton(() => CountdownService(sl(), baseUrl: baseUrl));
  _registerSingleton(() => MasterService(sl(), baseUrl: baseUrl));
  _registerSingleton(() => SettingsService(sl(), baseUrl: baseUrl));
  _registerSingleton(() => WeddingService(sl(), baseUrl: baseUrl));
  _registerSingleton(() => NoteService(sl(), baseUrl: baseUrl));
  _registerSingleton(() => BlogService(sl(), baseUrl: baseUrl));
  _registerSingleton(() => SubscriptionService(sl(), baseUrl: baseUrl));
}

ThemeCubit registerThemeCubit(BuildContext context) {
  final cubit = ThemeCubit(context);
  sl.registerLazySingleton(() => cubit);
  return cubit;
}

void _diDataSources() {
  _registerSingleton<AuthDataSource>(() {
    return AuthDataSourceImpl(sl(), sl(), sl());
  });
  _registerSingleton<ProfileDataSource>(() {
    return ProfileDataSourceImpl(sl(), sl(), sl());
  });
  _registerSingleton<PasswordDataSource>(() {
    return PasswordDataSourceImpl(sl(), sl());
  });
  _registerSingleton<WeddingDataSource>(() {
    return WeddingDataSourceImpl(sl(), sl(), sl());
  });
  _registerSingleton<AccommodationDataSource>(() {
    return AccommodationDataSourceImpl(sl(), sl());
  });
  _registerSingleton<EventDataSource>(() {
    return EventDataSourceImpl(sl(), sl());
  });
  _registerSingleton<MenuDataSource>(() {
    return MenuDataSourceImpl(sl(), sl());
  });
  _registerSingleton<RelationshipDataSource>(() {
    return RelationshipDataSourceImpl(sl(), sl());
  });
  _registerSingleton<TableDataSource>(() {
    return TableDataSourceImpl(sl(), sl());
  });
  _registerSingleton<TagDataSource>(() {
    return TagDataSourceImpl(sl(), sl());
  });
  _registerSingleton<HomeDataSource>(() {
    return HomeDataSourceImpl(sl(), sl());
  });
  _registerSingleton<GuestDataSource>(() {
    return GuestDataSourceImpl(sl(), sl(), sl());
  });
  _registerSingleton<CategoryDataSource>(() {
    return CategoryDataSourceImpl(sl(), sl());
  });
  _registerSingleton<ChecklistDataSource>(() {
    return ChecklistDataSourceImpl(sl(), sl(), sl());
  });
  _registerSingleton<BudgetDataSource>(() {
    return BudgetDataSourceImpl(sl(), sl(), sl());
  });
  _registerSingleton<SupplierDataSource>(() {
    return SupplierDataSourceImpl(sl(), sl(), sl());
  });
  _registerSingleton<TimetableDataSource>(() {
    return TimetableDataSourceImpl(sl(), sl(), sl());
  });
  _registerSingleton<CountdownDataSource>(() {
    return CountdownDataSourceImpl(sl(), sl(), sl());
  });
  _registerSingleton<AttachmentDataSource>(() {
    return AttachmentDataSourceImpl(sl(), sl());
  });
  _registerSingleton<MasterDataSource>(() {
    return MasterDataSourceImpl(sl(), sl(), sl());
  });
  _registerSingleton<SettingsDataSource>(() {
    return SettingsDataSourceImpl(sl(), sl(), sl());
  });
  _registerSingleton<NoteDataSource>(() {
    return NoteDataSourceImpl(sl(), sl());
  });
  _registerSingleton<BlogDataSource>(() {
    return BlogDataSourceImpl(sl(), sl());
  });
  _registerSingleton<SubscriptionDataSource>(() {
    return SubscriptionDataSourceImpl(sl(), sl());
  });
}

void _diRepositories() {
  _registerSingleton<AuthRepository>(() {
    return AuthRepositoryImpl(sl());
  });
  _registerSingleton<ProfileRepository>(() {
    return ProfileRepositoryImpl(sl());
  });
  _registerSingleton<PasswordRepository>(() {
    return PasswordRepositoryImpl(sl());
  });
  _registerSingleton<WeddingRepository>(() {
    return WeddingRepositoryImpl(sl());
  });
  _registerSingleton<AccommodationRepository>(() {
    return AccommodationRepositoryImpl(sl());
  });
  _registerSingleton<EventRepository>(() {
    return EventRepositoryImpl(sl());
  });
  _registerSingleton<MenuRepository>(() {
    return MenuRepositoryImpl(sl());
  });
  _registerSingleton<RelationshipRepository>(() {
    return RelationshipRepositoryImpl(sl());
  });
  _registerSingleton<TableRepository>(() {
    return TableRepositoryImpl(sl());
  });
  _registerSingleton<TagRepository>(() {
    return TagRepositoryImpl(sl());
  });
  _registerSingleton<HomeRepository>(() {
    return HomeRepositoryImpl(sl());
  });
  _registerSingleton<GuestRepository>(() {
    return GuestRepositoryImpl(sl());
  });
  _registerSingleton<CategoryRepository>(() {
    return CategoryRepositoryImpl(sl());
  });
  _registerSingleton<ChecklistRepository>(() {
    return ChecklistRepositoryImpl(sl());
  });
  _registerSingleton<BudgetRepository>(() {
    return BudgetRepositoryImpl(sl());
  });
  _registerSingleton<SupplierRepository>(() {
    return SupplierRepositoryImpl(sl());
  });
  _registerSingleton<TimetableRepository>(() {
    return TimetableRepositoryImpl(sl());
  });
  _registerSingleton<CountdownRepository>(() {
    return CountdownRepositoryImpl(sl());
  });
  _registerSingleton<AttachmentRepository>(() {
    return AttachmentRepositoryImpl(sl());
  });
  _registerSingleton<MasterRepository>(() {
    return MasterRepositoryImpl(sl());
  });
  _registerSingleton<SettingsRepository>(() {
    return SettingsRepositoryImpl(sl());
  });
  _registerSingleton<NoteRepository>(() {
    return NoteRepositoryImpl(sl());
  });
  _registerSingleton<BlogRepository>(() {
    return BlogRepositoryImpl(sl());
  });
  _registerSingleton<SubscriptionRepository>(() {
    return SubscriptionRepositoryImpl(sl());
  });
}

void _diUseCases() {
  // Authentication Use Cases
  _registerSingleton(() => AuthUC(sl()));
  _registerSingleton(() => LoginUC(sl()));
  _registerSingleton(() => SignupUC(sl()));
  _registerSingleton(() => SocialLoginUC(sl()));
  _registerSingleton(() => SocialSignupUC(sl()));
  _registerSingleton(() => GetProfileUC(sl()));
  _registerSingleton(() => GetLocalProfileUC(sl()));
  _registerSingleton(() => UpdateProfileUC(sl()));
  _registerSingleton(() => LogoutUC(sl()));
  _registerSingleton(() => DeleteAccountUC(sl()));
  _registerSingleton(() => ResendCodeUC(sl()));
  _registerSingleton(() => VerifyCodeUC(sl()));
  _registerSingleton(() => ValidateCodeUC(sl()));
  _registerSingleton(() => ForgotPasswordUC(sl()));
  _registerSingleton(() => ResetPasswordUC(sl()));
  _registerSingleton(() => ChangePasswordUC(sl()));

  // Settings Use Cases
  _registerSingleton(() => SetLanguageCurrencyUC(sl()));
  _registerSingleton(() => GetLanguageCurrencyUC(sl()));
  _registerSingleton(() => SetIntroductionUC(sl()));

  // Wedding Use Cases
  _registerSingleton(() => GetWeddingQuestionsUC(sl()));
  _registerSingleton(() => CreateWeddingUC(sl()));
  _registerSingleton(() => UpdateWeddingUC(sl()));
  _registerSingleton(() => WeddingUsersUC(sl()));

  // Table Use Cases
  _registerSingleton(() => GetTablesUC(sl()));
  _registerSingleton(() => CreateTableUC(sl()));
  _registerSingleton(() => UpdateTableUC(sl()));

  // Menu Use Cases
  _registerSingleton(() => GetMenusUC(sl()));
  _registerSingleton(() => CreateMenuUC(sl()));
  _registerSingleton(() => UpdateMenuUC(sl()));

  // Event Use Cases
  _registerSingleton(() => GetEventsUC(sl()));
  _registerSingleton(() => CreateEventUC(sl()));
  _registerSingleton(() => UpdateEventUC(sl()));

  // Relationship Use Cases
  _registerSingleton(() => GetRelationshipsUC(sl()));
  _registerSingleton(() => CreateRelationshipUC(sl()));
  _registerSingleton(() => UpdateRelationshipUC(sl()));

  // Accommodation Use Cases
  _registerSingleton(() => GetAccommodationsUC(sl()));
  _registerSingleton(() => CreateAccommodationUC(sl()));
  _registerSingleton(() => UpdateAccommodationUC(sl()));

  // Tag Use Cases
  _registerSingleton(() => GetTagsUC(sl()));
  _registerSingleton(() => CreateTagUC(sl()));
  _registerSingleton(() => UpdateTagUC(sl()));

  // Category Use Cases
  _registerSingleton(() => GetCategoryUC(sl()));
  _registerSingleton(() => CreateCategoryUC(sl()));
  _registerSingleton(() => UpdateCategoryUC(sl()));
  _registerSingleton(() => DeleteCategoryUC(sl()));

  // Home Use Case
  _registerSingleton(() => GetHomeUC(sl()));

  // Guest Use Cases
  _registerSingleton(() => GetGuestsUC(sl()));
  _registerSingleton(() => CreateGuestUC(sl()));
  _registerSingleton(() => UpdateGuestUC(sl()));
  _registerSingleton(() => DeleteGuestUC(sl()));
  _registerSingleton(() => GetGuestUC(sl()));
  _registerSingleton(() => MoveGuestsUC(sl()));
  _registerSingleton(() => DeleteGuestsUC(sl()));
  _registerSingleton(() => ResetGuestsUC(sl()));
  _registerSingleton(() => GetGuestAnalyticsUC(sl()));
  _registerSingleton(() => SearchGuestUC(sl()));
  _registerSingleton(() => GetGiftsUC(sl()));

  // Checklist Use Cases
  _registerSingleton(() => GetChecklistsUC(sl()));
  _registerSingleton(() => CreateChecklistUC(sl()));
  _registerSingleton(() => UpdateChecklistUC(sl()));
  _registerSingleton(() => DeleteChecklistUC(sl()));
  _registerSingleton(() => GetChecklistUC(sl()));
  _registerSingleton(() => MoveChecklistsUC(sl()));
  _registerSingleton(() => DeleteChecklistsUC(sl()));
  _registerSingleton(() => GetChecklistAnalyticsUC(sl()));
  _registerSingleton(() => SearchChecklistUC(sl()));

  // Budget Use Cases
  _registerSingleton(() => GetBudgetsUC(sl()));
  _registerSingleton(() => GetBudgetGroupsUC(sl()));
  _registerSingleton(() => CreateBudgetUC(sl()));
  _registerSingleton(() => UpdateBudgetUC(sl()));
  _registerSingleton(() => DeleteBudgetUC(sl()));
  _registerSingleton(() => GetBudgetDetailsUC(sl()));
  _registerSingleton(() => MoveBudgetsUC(sl()));
  _registerSingleton(() => DeleteBudgetsUC(sl()));
  _registerSingleton(() => GetBudgetAnalyticsUC(sl()));
  _registerSingleton(() => SearchBudgetUC(sl()));

  // Supplier Use Cases
  _registerSingleton(() => GetSuppliersUC(sl()));
  _registerSingleton(() => GetSupplierGroupsUC(sl()));
  _registerSingleton(() => CreateSupplierUC(sl()));
  _registerSingleton(() => UpdateSupplierUC(sl()));
  _registerSingleton(() => DeleteSupplierUC(sl()));
  _registerSingleton(() => GetSupplierUC(sl()));
  _registerSingleton(() => MoveSuppliersUC(sl()));
  _registerSingleton(() => DeleteSuppliersUC(sl()));
  _registerSingleton(() => GetSupplierAnalyticsUC(sl()));
  _registerSingleton(() => SearchSupplierUC(sl()));

  // Timetable Use Cases
  _registerSingleton(() => GetTimetableTemplatesUC(sl()));
  _registerSingleton(() => GetTimetablesUC(sl()));
  _registerSingleton(() => CreateTimetableUC(sl()));
  _registerSingleton(() => UpdateTimetableUC(sl()));
  _registerSingleton(() => DeleteTimelineUC(sl()));
  _registerSingleton(() => GetTimetableUC(sl()));

  // Countdown Use Cases
  _registerSingleton(() => GetCountdownsUC(sl()));
  _registerSingleton(() => CreateCountdownUC(sl()));
  _registerSingleton(() => UpdateCountdownUC(sl()));
  _registerSingleton(() => DeleteCountdownUC(sl()));
  _registerSingleton(() => GetCountdownUC(sl()));

  // Attachment Use Cases
  _registerSingleton(() => DeleteAttachmentUC(sl()));

  // Import/Export Use Cases
  _registerSingleton(() => ExportUC(sl()));
  _registerSingleton(() => GetCountsUC(sl()));
  _registerSingleton(() => GetStaticGalleryUC(sl()));

  // Settings Use Cases
  _registerSingleton(() => ContactUsUC(sl()));
  _registerSingleton(() => GetTicketsUC(sl()));
  _registerSingleton(() => SubmitFeedbackUC(sl()));
  _registerSingleton(() => FeatureRequestUC(sl()));

  // Note Use Cases
  _registerSingleton(() => GetNotesUC(sl()));
  _registerSingleton(() => SaveNoteUC(sl()));
  _registerSingleton(() => DeleteNoteUC(sl()));

  // Blog and Useful Info Use Cases
  _registerSingleton(() => GetBlogsUC(sl()));
  _registerSingleton(() => GetBlogUC(sl()));
  _registerSingleton(() => GetTipsUC(sl()));
  _registerSingleton(() => GetTipsDetailsUC(sl()));
  _registerSingleton(() => TipsFavouriteUC(sl()));

  // Static Page Use Cases
  _registerSingleton(() => GetStaticPageUseCase(sl()));
  _registerSingleton(() => GetFaqsUC(sl()));

  // Subscription Use Cases
  _registerSingleton(() => GetSubscriptionsUseCase(sl()));
}

void _diPresentations() {
  // Cubits
  _registerSingleton(() => AuthCubit(sl(), sl(), sl(), sl()));
  _registerFactory(() => LandingCubit(sl()));
  _registerFactory(() => CurrencyCubit(sl(), sl()));
  _registerFactory(() => RegisterCubit());
  _registerFactory(() => PhoneCubit(sl(), sl(), sl(), sl(), sl(), sl()));
  _registerFactory(() => PasswordCubit(sl(), sl()));
  _registerFactory(() => OnboardingQuestionsCubit(sl(), sl()));

  _registerSingleton(() => TableCubit(sl(), sl(), sl()));
  _registerSingleton(() => MenuCubit(sl(), sl(), sl()));
  _registerSingleton(() => EventCubit(sl()));
  _registerSingleton(() => RelationshipCubit(sl(), sl(), sl()));
  _registerSingleton(() => AccommodationCubit(sl(), sl(), sl()));
  _registerSingleton(() => TagCubit(sl(), sl(), sl()));
  _registerSingleton(() => UsersCubit(sl()));

  // Category Cubit
  _registerFactory(() => CreateCategoryCubit(sl(), sl(), sl()));
  _registerSingleton(() => CategoriesCubit(sl()));

  // Home Cubit
  _registerFactory(() => HomeCubit(sl(), sl(), sl()));

  // CheckList Cubit
  _registerFactory(() => ChecklistCubit(sl(), sl(), sl(), sl(), sl()));
  _registerFactory(() => CreateChecklistCubit(sl(), sl(), sl(), sl(), sl()));
  _registerFactory(() => SearchChecklistCubit(sl(), sl()));

  // GuestList Cubit
  _registerFactory(() => GuestsCubit(sl(), sl(), sl(), sl(), sl(), sl()));
  _registerFactory(() => CreateGuestCubit(sl(), sl(), sl(), sl(), sl()));
  _registerFactory(() => SearchGuestCubit(sl(), sl()));
  _registerFactory(() => GiftsCubit(sl()));

  // Budgets Cubit
  _registerFactory(() => BudgetCubit(sl(), sl(), sl(), sl(), sl(), sl()));
  _registerFactory(
    () => CreateExpenseCubit(sl(), sl(), sl(), sl(), sl(), sl()),
  );
  _registerFactory(() => SearchBudgetCubit(sl(), sl()));

  // Suppliers Cubit
  _registerFactory(() => SupplierCubit(sl(), sl(), sl(), sl(), sl()));
  _registerFactory(
    () => CreateSupplierCubit(sl(), sl(), sl(), sl(), sl(), sl(), sl(), sl()),
  );
  _registerFactory(() => SearchSupplierCubit(sl(), sl()));

  // Analytics Cubit
  _registerFactory(() => AnalyticsCubit(sl(), sl(), sl(), sl()));

  // Profile Cubit
  _registerSingleton(() {
    return ProfileCubit(sl(), sl(), sl(), sl(), sl(), sl(), sl());
  });

  // Timetable Cubit
  _registerFactory(() => TimetablesCubit(sl(), sl()));
  _registerFactory(() => CreateTimetableCubit(sl(), sl()));
  _registerFactory(() => TimetableDetailsCubit(sl(), sl()));

  // Countdown Cubit
  _registerFactory(() => CountdownCubit(sl()));
  _registerFactory(() => CreateCountdownCubit(sl(), sl(), sl(), sl(), sl()));
  _registerFactory(() => CountdownTemplateCubit());

  // Settings Cubit
  _registerFactory(() => StaticPageCubit(sl()));
  _registerFactory(() => GalleryCubit(sl()));
  _registerFactory(() => ContactUsCubit(sl()));
  _registerFactory(() => FeedbackCubit(sl()));
  _registerFactory(() => FeatureRequestCubit(sl()));
  _registerFactory(() => NotificationCubit());
  _registerSingleton(() => WidgetService(sl()));
  _registerFactory(() => SubscriptionCubit(sl(), sl()));

  _registerSingleton(() => SubscriptionCubit(sl(), sl()));

  _registerFactory(() => EarningsCubit());
  _registerFactory(() => NotesCubit(sl()));
  _registerFactory(() => NoteDetailsCubit(sl(), sl()));
  _registerFactory(() => TipsCubit(sl(), sl(), sl()));
  _registerFactory(() => FaqsCubit(sl()));
  _registerFactory(() => TicketsCubit(sl()));

  // Screens
  _registerSingleton(SplashScreen.new);
  _registerSingleton(LoginScreen.new);
  _registerSingleton(LandingScreen.new);
  _registerSingleton(CurrencyScreen.new);
  _registerSingleton(RegisterScreen.new);
  _registerSingleton(PhoneNumberScreen.new);
  _registerSingleton(PhoneVerifyScreen.new);
  _registerSingleton(ResetPasswordScreen.new);
  _registerSingleton(ChangePasswordScreen.new);
  _registerSingleton(OnboardingQuestionsScreen.new);

  // Categories Screen
  _registerSingleton(CategoriesScreen.new);
  _registerSingleton(CreateCategoryScreen.new);

  // Home Screen
  _registerSingleton(HomeScreen.new);

  // CheckList Screen
  _registerSingleton(ChecklistScreen.new);
  _registerSingleton(CreateChecklistScreen.new);
  _registerSingleton(ChecklistAnalyticsScreen.new);
  _registerSingleton(SearchChecklistScreen.new);

  // GuestList Screen
  _registerSingleton(GuestsScreen.new);
  _registerSingleton(CreateGuestScreen.new);
  _registerSingleton(GuestAnalyticsScreen.new);
  _registerSingleton(SearchGuestScreen.new);
  _registerSingleton(GiftsScreen.new);

  // Budget Screen
  _registerSingleton(BudgetScreen.new);
  _registerSingleton(CreateExpenseScreen.new);
  _registerSingleton(BudgetAnalyticsScreen.new);
  _registerSingleton(SearchBudgetScreen.new);

  // Supplier Screen
  _registerSingleton(SupplierScreen.new);
  _registerSingleton(CreateSupplierScreen.new);
  _registerSingleton(SupplierAnalyticsScreen.new);
  _registerSingleton(SearchSupplierScreen.new);

  // Profile Screen
  _registerSingleton(AccountScreen.new);
  _registerSingleton(ProfileScreen.new);
  _registerSingleton(ImageViewScreen.new);

  // Timetable Screen
  _registerSingleton(TimetablesScreen.new);
  _registerSingleton(CreateTimetableScreen.new);
  _registerSingleton(TimetableDetailsScreen.new);

  // Countdown Screen
  _registerSingleton(CountdownScreen.new);
  _registerSingleton(CreateCountdownScreen.new);
  _registerSingleton(CountdownTemplateScreen.new);

  _registerSingleton(SettingsScreen.new);
  _registerSingleton(StaticPageScreen.new);
  _registerSingleton(GalleryScreen.new);
  _registerSingleton(ContactUsScreen.new);
  _registerSingleton(FeedbackScreen.new);
  _registerSingleton(FeatureRequestScreen.new);
  _registerSingleton(NotificationsScreen.new);
  _registerSingleton(NotificationSettingsScreen.new);
  _registerSingleton(SubscriptionsScreen.new);
  _registerSingleton(SubscriptionScreen.new);
  _registerSingleton(PlanTogetherScreen.new);
  _registerSingleton(InviteCollaboratorScreen.new);
  _registerSingleton(ReferralProgramScreen.new);
  _registerSingleton(EarningsScreen.new);
  _registerSingleton(NotesScreen.new);
  _registerSingleton(NoteDetailsScreen.new);
  _registerSingleton(TipsScreen.new);
  _registerSingleton(TipsDetailsScreen.new);
  _registerSingleton(BlogsDetailsScreen.new);
  _registerSingleton(FaqsScreen.new);
  _registerSingleton(TicketsScreen.new);
}
