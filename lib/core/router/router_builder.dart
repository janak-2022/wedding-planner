import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:perfect_wedding_planner/index.dart';

part 'router_builder.g.dart';

const String pId = 'id';
const String pTitle = 'title';
const String pCode = 'code';
const String pMobile = 'mobile';
const String pImage = 'image';
const String pFirstName = 'first-name';
const String pLastName = 'last-name';
const String pInviteCode = 'invite-code';
const String pReferralCode = 'referral-code';

class RoutesNames {
  static const String root = '/';

  static const String invite = 'invite';

  static const String splash = 'splash';
  static const String landing = 'landing';
  static const String currency = 'currency';
  static const String login = 'login';
  static const String register = "register";
  static const String phoneNumber = "phone-number";
  static const String phoneVerify = "phone-verify";
  static const String resetPassword = "reset-password";
  static const String changePassword = "change-password";
  static const String onboardingQuestions = "onboarding-questions";
  static const String imageView = 'image-view';
  static const String account = 'account';
  static const String profile = 'profile';
  static const String settings = 'settings';
  static const String staticPage = 'static-page';
  static const String gallery = 'gallery';
  static const String contactUs = 'contact-us';
  static const String feedback = 'submitFeedback';
  static const String featureRequest = 'featureRequest';
  static const String notifications = 'notifications';
  static const String notificationSettings = 'notification-settings';
  static const String planTogether = 'plan-together';
  static const String inviteCollaborator = 'invite-collaborator';
  static const String referralProgram = 'referral-program';
  static const String earning = 'earning';
  static const String notes = 'notes';
  static const String noteDetails = 'note-details';
  static const String usefulInformations = 'useful-informations';
  static const String usefulInformation = 'useful-information';
  static const String blogs = 'blogs';
  static const String faqs = 'faqs';
  static const String subscriptions = 'subscriptions';
  static const String subscription = 'subscription';
  static const String tickets = 'tickets';

  // Categories Routes
  static const String categories = 'categories';
  static const String createCategories = 'create-categories';

  // Home Routes
  static const String home = 'home';

  // CheckList Routes
  static const String checklist = 'checklist';
  static const String createChecklist = 'create-checklist';
  static const String checklistAnalytics = "checklist-analytics";
  static const String searchChecklist = 'search-checklist';

  // GuestList Routes
  static const String guests = 'guests';
  static const String createGuest = "create-guest";
  static const String guestAnalytics = "guest-analytics";
  static const String searchGuest = 'search-guest';
  static const String guestGifts = 'guest-gifts';

  // Budget Routes
  static const String budget = 'budget';
  static const String createExpense = 'create-expense';
  static const String budgetAnalytics = "budget-analytics";
  static const String searchBudget = 'search-budget';

  // Supplier Routes
  static const String supplier = 'supplier';
  static const String createSupplier = "create-supplier";
  static const String supplierAnalytics = "supplier-analytics";
  static const String searchSupplier = 'search-supplier';

  // Timetable Routes
  static const String timetables = 'timetables';
  static const String createTimetable = 'create-timetables';
  static const String timetableDetails = 'timetable-details';

  // Countdown Routes
  static const String countdown = 'countdown';
  static const String createCountdown = 'create-countdown';
  static const String countdownTemplate = 'countdown-template';
}

@TypedGoRoute<SplashRoute>(
  name: RoutesNames.splash,
  path: '${RoutesNames.root}${RoutesNames.splash}',
)
class SplashRoute extends GoRouteData with _$SplashRoute {
  const SplashRoute();

  @override
  Widget build(BuildContext context, GoRouterState state) {
    return sl<SplashScreen>();
  }
}

@TypedGoRoute<LandingRoute>(
  name: RoutesNames.landing,
  path: '${RoutesNames.root}${RoutesNames.landing}',
)
class LandingRoute extends GoRouteData with _$LandingRoute {
  const LandingRoute();

  @override
  Widget build(BuildContext context, GoRouterState state) {
    return BlocProvider(
      create: (context) => sl<LandingCubit>(),
      child: sl<LandingScreen>(),
    );
  }
}

@TypedGoRoute<CurrencyRoute>(
  name: RoutesNames.currency,
  path: '${RoutesNames.root}${RoutesNames.currency}',
)
class CurrencyRoute extends GoRouteData with _$CurrencyRoute {
  const CurrencyRoute();

  @override
  Widget build(BuildContext context, GoRouterState state) {
    return BlocProvider(
      create: (context) => sl<CurrencyCubit>(),
      child: sl<CurrencyScreen>(),
    );
  }
}

@TypedGoRoute<LoginRoute>(
  name: RoutesNames.login,
  path: '${RoutesNames.root}${RoutesNames.login}',
)
class LoginRoute extends GoRouteData with _$LoginRoute {
  const LoginRoute();

  @override
  Widget build(BuildContext context, GoRouterState state) {
    return sl<LoginScreen>();
  }
}

@TypedGoRoute<RegisterRoute>(
  name: RoutesNames.register,
  path: '${RoutesNames.root}${RoutesNames.register}',
)
class RegisterRoute extends GoRouteData with _$RegisterRoute {
  const RegisterRoute();

  @override
  Widget build(BuildContext context, GoRouterState state) {
    return BlocProvider(
      create: (context) => sl<RegisterCubit>(),
      child: sl<RegisterScreen>(),
    );
  }
}

@TypedGoRoute<PhoneNumberRoute>(
  name: RoutesNames.phoneNumber,
  path: '${RoutesNames.root}${RoutesNames.phoneNumber}',
)
class PhoneNumberRoute extends GoRouteData with _$PhoneNumberRoute {
  const PhoneNumberRoute({this.$extra});

  final RegisterParams? $extra;

  @override
  Widget build(BuildContext context, GoRouterState state) {
    return BlocProvider(
      create: (context) => sl<PhoneCubit>(),
      child: sl<PhoneNumberScreen>(),
    );
  }
}

@TypedGoRoute<PhoneVerifyRoute>(
  name: RoutesNames.phoneVerify,
  path: '${RoutesNames.root}${RoutesNames.phoneVerify}',
)
class PhoneVerifyRoute extends GoRouteData with _$PhoneVerifyRoute {
  const PhoneVerifyRoute({this.$extra});

  final VerificationParams? $extra;

  @override
  Widget build(BuildContext context, GoRouterState state) {
    return BlocProvider(
      create: (context) => sl<PhoneCubit>(),
      child: sl<PhoneVerifyScreen>(),
    );
  }
}

@TypedGoRoute<ResetPasswordRoute>(
  name: RoutesNames.resetPassword,
  path: '${RoutesNames.root}${RoutesNames.resetPassword}',
)
class ResetPasswordRoute extends GoRouteData with _$ResetPasswordRoute {
  const ResetPasswordRoute({this.$extra});

  final VerificationParams? $extra;

  @override
  Widget build(BuildContext context, GoRouterState state) {
    return BlocProvider(
      create: (context) => sl<PasswordCubit>(),
      child: sl<ResetPasswordScreen>(),
    );
  }
}

@TypedGoRoute<ChangePasswordRoute>(
  name: RoutesNames.changePassword,
  path: '${RoutesNames.root}${RoutesNames.changePassword}',
)
class ChangePasswordRoute extends GoRouteData with _$ChangePasswordRoute {
  const ChangePasswordRoute();

  @override
  Widget build(BuildContext context, GoRouterState state) {
    return BlocProvider(
      create: (context) => sl<PasswordCubit>(),
      child: sl<ChangePasswordScreen>(),
    );
  }
}

@TypedGoRoute<OnboardingQuestionsRoute>(
  name: RoutesNames.onboardingQuestions,
  path: '${RoutesNames.root}${RoutesNames.onboardingQuestions}',
)
class OnboardingQuestionsRoute extends GoRouteData
    with _$OnboardingQuestionsRoute {
  const OnboardingQuestionsRoute();

  @override
  Widget build(BuildContext context, GoRouterState state) {
    return BlocProvider(
      create: (context) => sl<OnboardingQuestionsCubit>(),
      child: sl<OnboardingQuestionsScreen>(),
    );
  }
}

@TypedGoRoute<ImageViewRoutes>(
  name: RoutesNames.imageView,
  path: '${RoutesNames.root}${RoutesNames.imageView}/:${pImage}/:${pTitle}',
)
class ImageViewRoutes extends GoRouteData with _$ImageViewRoutes {
  const ImageViewRoutes(this.image, this.title);

  final String image;
  final String title;

  @override
  Widget build(BuildContext context, GoRouterState state) {
    return sl<ImageViewScreen>();
  }
}

@TypedGoRoute<CategoriesRoute>(
  name: RoutesNames.categories,
  path: '${RoutesNames.root}${RoutesNames.categories}',
)
class CategoriesRoute extends GoRouteData with _$CategoriesRoute {
  const CategoriesRoute({this.$extra});

  final Category? $extra;

  @override
  Widget build(BuildContext context, GoRouterState state) {
    return sl<CategoriesScreen>();
  }
}

@TypedGoRoute<CreateCategoryRoute>(
  name: RoutesNames.createCategories,
  path: '${RoutesNames.root}${RoutesNames.createCategories}',
)
class CreateCategoryRoute extends GoRouteData with _$CreateCategoryRoute {
  const CreateCategoryRoute({this.$extra});

  final Category? $extra;

  @override
  Widget build(BuildContext context, GoRouterState state) {
    return BlocProvider(
      create: (context) => sl<CreateCategoryCubit>(),
      child: sl<CreateCategoryScreen>(),
    );
  }
}

/*Accounts Screen*/
@TypedGoRoute<ProfileRoute>(
  name: RoutesNames.profile,
  path: '${RoutesNames.root}${RoutesNames.profile}',
)
class ProfileRoute extends GoRouteData with _$ProfileRoute {
  const ProfileRoute();

  @override
  Widget build(BuildContext context, GoRouterState state) {
    return sl<ProfileScreen>();
  }
}

@TypedGoRoute<AccountRoute>(
  name: RoutesNames.account,
  path: '${RoutesNames.root}${RoutesNames.account}',
)
class AccountRoute extends GoRouteData with _$AccountRoute {
  const AccountRoute();

  @override
  Widget build(BuildContext context, GoRouterState state) {
    return sl<AccountScreen>();
  }
}

@TypedGoRoute<SettingsRoute>(
  name: RoutesNames.settings,
  path: '${RoutesNames.root}${RoutesNames.settings}',
)
class SettingsRoute extends GoRouteData with _$SettingsRoute {
  const SettingsRoute();

  @override
  Widget build(BuildContext context, GoRouterState state) {
    return sl<SettingsScreen>();
  }
}

@TypedGoRoute<StaticPageRoute>(
  name: RoutesNames.staticPage,
  path: '${RoutesNames.root}${RoutesNames.staticPage}',
)
class StaticPageRoute extends GoRouteData with _$StaticPageRoute {
  const StaticPageRoute({this.$extra});

  final StaticPage? $extra;

  @override
  Widget build(BuildContext context, GoRouterState state) {
    return BlocProvider(
      create: (context) => sl<StaticPageCubit>(),
      child: sl<StaticPageScreen>(),
    );
  }
}

@TypedGoRoute<GalleryRoute>(
  name: RoutesNames.gallery,
  path: '${RoutesNames.root}${RoutesNames.gallery}',
)
class GalleryRoute extends GoRouteData with _$GalleryRoute {
  const GalleryRoute({this.$extra});

  final String? $extra;

  @override
  Widget build(BuildContext context, GoRouterState state) {
    return BlocProvider(
      create: (context) => sl<GalleryCubit>(),
      child: sl<GalleryScreen>(),
    );
  }
}

@TypedGoRoute<ContactUsRoute>(
  name: RoutesNames.contactUs,
  path: '${RoutesNames.root}${RoutesNames.contactUs}',
)
class ContactUsRoute extends GoRouteData with _$ContactUsRoute {
  const ContactUsRoute();

  @override
  Widget build(BuildContext context, GoRouterState state) {
    return BlocProvider(
      create: (context) => sl<ContactUsCubit>(),
      child: sl<ContactUsScreen>(),
    );
  }
}

@TypedGoRoute<FeedbackRoute>(
  name: RoutesNames.feedback,
  path: '${RoutesNames.root}${RoutesNames.feedback}',
)
class FeedbackRoute extends GoRouteData with _$FeedbackRoute {
  const FeedbackRoute();

  @override
  Widget build(BuildContext context, GoRouterState state) {
    return BlocProvider(
      create: (context) => sl<FeedbackCubit>(),
      child: sl<FeedbackScreen>(),
    );
  }
}

@TypedGoRoute<FeatureRequestRoute>(
  name: RoutesNames.featureRequest,
  path: '${RoutesNames.root}${RoutesNames.featureRequest}',
)
class FeatureRequestRoute extends GoRouteData with _$FeatureRequestRoute {
  const FeatureRequestRoute();

  @override
  Widget build(BuildContext context, GoRouterState state) {
    return BlocProvider(
      create: (context) => sl<FeatureRequestCubit>(),
      child: sl<FeatureRequestScreen>(),
    );
  }
}

@TypedGoRoute<NotificationsRoute>(
  name: RoutesNames.notifications,
  path: '${RoutesNames.root}${RoutesNames.notifications}',
)
class NotificationsRoute extends GoRouteData with _$NotificationsRoute {
  const NotificationsRoute();

  @override
  Widget build(BuildContext context, GoRouterState state) {
    return BlocProvider(
      create: (context) => sl<NotificationCubit>(),
      child: sl<NotificationsScreen>(),
    );
  }
}

@TypedGoRoute<NotificationSettingsRoute>(
  name: RoutesNames.notificationSettings,
  path: '${RoutesNames.root}${RoutesNames.notificationSettings}',
)
class NotificationSettingsRoute extends GoRouteData
    with _$NotificationSettingsRoute {
  const NotificationSettingsRoute();

  @override
  Widget build(BuildContext context, GoRouterState state) {
    return sl<NotificationSettingsScreen>();
  }
}

@TypedGoRoute<SubscriptionsRoute>(
  name: RoutesNames.subscriptions,
  path: '${RoutesNames.root}${RoutesNames.subscriptions}',
)
class SubscriptionsRoute extends GoRouteData with _$SubscriptionsRoute {
  const SubscriptionsRoute();

  @override
  Widget build(BuildContext context, GoRouterState state) {
    return sl<SubscriptionsScreen>();
  }
}

@TypedGoRoute<SubscriptionRoute>(
  name: RoutesNames.subscription,
  path: '${RoutesNames.root}${RoutesNames.subscription}',
)
class SubscriptionRoute extends GoRouteData with _$SubscriptionRoute {
  const SubscriptionRoute();

  @override
  Widget build(BuildContext context, GoRouterState state) {
    return sl<SubscriptionScreen>();
  }
}

@TypedGoRoute<PlanTogetherRoute>(
  name: RoutesNames.planTogether,
  path: '${RoutesNames.root}${RoutesNames.planTogether}',
)
class PlanTogetherRoute extends GoRouteData with _$PlanTogetherRoute {
  const PlanTogetherRoute();

  @override
  Widget build(BuildContext context, GoRouterState state) {
    return sl<PlanTogetherScreen>();
  }
}

@TypedGoRoute<InviteCollaboratorRoute>(
  name: RoutesNames.inviteCollaborator,
  path: '${RoutesNames.root}${RoutesNames.inviteCollaborator}',
)
class InviteCollaboratorRoute extends GoRouteData
    with _$InviteCollaboratorRoute {
  const InviteCollaboratorRoute();

  @override
  Widget build(BuildContext context, GoRouterState state) {
    return sl<InviteCollaboratorScreen>();
  }
}

@TypedGoRoute<ReferralProgramRoute>(
  name: RoutesNames.referralProgram,
  path: '${RoutesNames.root}${RoutesNames.referralProgram}',
)
class ReferralProgramRoute extends GoRouteData with _$ReferralProgramRoute {
  const ReferralProgramRoute();

  @override
  Widget build(BuildContext context, GoRouterState state) {
    return sl<ReferralProgramScreen>();
  }
}

@TypedGoRoute<EarningsRoute>(
  name: RoutesNames.earning,
  path: '${RoutesNames.root}${RoutesNames.earning}',
)
class EarningsRoute extends GoRouteData with _$EarningsRoute {
  const EarningsRoute();

  @override
  Widget build(BuildContext context, GoRouterState state) {
    return BlocProvider(
      create: (context) => sl<EarningsCubit>(),
      child: sl<EarningsScreen>(),
    );
  }
}

@TypedGoRoute<NotesRoute>(
  name: RoutesNames.notes,
  path: '${RoutesNames.root}${RoutesNames.notes}',
)
class NotesRoute extends GoRouteData with _$NotesRoute {
  const NotesRoute();

  @override
  Widget build(BuildContext context, GoRouterState state) {
    return BlocProvider(
      create: (context) => sl<NotesCubit>(),
      child: sl<NotesScreen>(),
    );
  }
}

@TypedGoRoute<NoteDetailsRoute>(
  name: RoutesNames.noteDetails,
  path: '${RoutesNames.root}${RoutesNames.noteDetails}',
)
class NoteDetailsRoute extends GoRouteData with _$NoteDetailsRoute {
  const NoteDetailsRoute({this.$extra});

  final Note? $extra;

  @override
  Widget build(BuildContext context, GoRouterState state) {
    return BlocProvider(
      create: (context) => sl<NoteDetailsCubit>(),
      child: sl<NoteDetailsScreen>(),
    );
  }
}

@TypedGoRoute<TipsRoute>(
  name: RoutesNames.usefulInformations,
  path: '${RoutesNames.root}${RoutesNames.usefulInformations}',
)
class TipsRoute extends GoRouteData with _$TipsRoute {
  const TipsRoute();

  @override
  Widget build(BuildContext context, GoRouterState state) {
    return BlocProvider(
      create: (context) => sl<TipsCubit>(),
      child: sl<TipsScreen>(),
    );
  }
}

@TypedGoRoute<TipsDetailsRoute>(
  name: RoutesNames.usefulInformation,
  path: '${RoutesNames.root}${RoutesNames.usefulInformation}/:${pId}',
)
class TipsDetailsRoute extends GoRouteData with _$TipsDetailsRoute {
  const TipsDetailsRoute({required this.id});

  final String id;

  @override
  Widget build(BuildContext context, GoRouterState state) {
    return BlocProvider(
      create: (context) => sl<TipsCubit>(),
      child: sl<TipsDetailsScreen>(),
    );
  }
}

@TypedGoRoute<BogsDetailsRoute>(
  name: RoutesNames.blogs,
  path: '${RoutesNames.root}${RoutesNames.blogs}',
)
class BogsDetailsRoute extends GoRouteData with _$BogsDetailsRoute {
  const BogsDetailsRoute({this.$extra});

  final Blog? $extra;

  @override
  Widget build(BuildContext context, GoRouterState state) {
    return BlocProvider(
      create: (context) => sl<TipsCubit>(),
      child: sl<BlogsDetailsScreen>(),
    );
  }
}

@TypedGoRoute<FaqsRoute>(
  name: RoutesNames.faqs,
  path: '${RoutesNames.root}${RoutesNames.faqs}',
)
class FaqsRoute extends GoRouteData with _$FaqsRoute {
  const FaqsRoute();

  @override
  Widget build(BuildContext context, GoRouterState state) {
    return BlocProvider(
      create: (context) => sl<FaqsCubit>(),
      child: sl<FaqsScreen>(),
    );
  }
}

@TypedGoRoute<TicketsRoute>(
  name: RoutesNames.tickets,
  path: '${RoutesNames.root}${RoutesNames.tickets}',
)
class TicketsRoute extends GoRouteData with _$TicketsRoute {
  const TicketsRoute();

  @override
  Widget build(BuildContext context, GoRouterState state) {
    return BlocProvider(
      create: (context) => sl<TicketsCubit>(),
      child: sl<TicketsScreen>(),
    );
  }
}

@TypedStatefulShellRoute<RootShellRoute>(
  branches: [
    TypedStatefulShellBranch(
      routes: [
        TypedGoRoute<HomeRoute>(
          name: RoutesNames.home,
          path: '${RoutesNames.root}${RoutesNames.home}',
        ),
      ],
    ),
    TypedStatefulShellBranch(
      routes: [
        TypedGoRoute<ChecklistRoute>(
          name: RoutesNames.checklist,
          path: '${RoutesNames.root}${RoutesNames.checklist}',
        ),
      ],
    ),
    TypedStatefulShellBranch(
      routes: [
        TypedGoRoute<GuestsRoute>(
          name: RoutesNames.guests,
          path: '${RoutesNames.root}${RoutesNames.guests}',
        ),
      ],
    ),
    TypedStatefulShellBranch(
      routes: [
        TypedGoRoute<BudgetRoute>(
          name: RoutesNames.budget,
          path: '${RoutesNames.root}${RoutesNames.budget}',
        ),
      ],
    ),
    TypedStatefulShellBranch(
      routes: [
        TypedGoRoute<SupplierRoute>(
          name: RoutesNames.supplier,
          path: '${RoutesNames.root}${RoutesNames.supplier}',
        ),
      ],
    ),
  ],
)
class RootShellRoute extends StatefulShellRouteData {
  const RootShellRoute();

  @override
  Widget builder(context, state, navigationShell) {
    return BottomNavigation(navigationShell: navigationShell);
  }
}

/* Home Routes */
class HomeRoute extends GoRouteData with _$HomeRoute {
  const HomeRoute();

  @override
  Widget build(BuildContext context, GoRouterState state) {
    return BlocProvider(
      create: (context) => sl<HomeCubit>(),
      child: sl<HomeScreen>(),
    );
  }
}

/* Checklist Routes */
class ChecklistRoute extends GoRouteData with _$ChecklistRoute {
  const ChecklistRoute();

  @override
  Widget build(BuildContext context, GoRouterState state) {
    return BlocProvider(
      create: (context) => sl<ChecklistCubit>(),
      child: sl<ChecklistScreen>(),
    );
  }
}

@TypedGoRoute<CreateChecklistRoute>(
  name: RoutesNames.createChecklist,
  path: '${RoutesNames.root}${RoutesNames.createChecklist}',
)
class CreateChecklistRoute extends GoRouteData with _$CreateChecklistRoute {
  const CreateChecklistRoute({this.id});

  final String? id;

  @override
  Widget build(BuildContext context, GoRouterState state) {
    return BlocProvider(
      create: (context) => sl<CreateChecklistCubit>(),
      child: sl<CreateChecklistScreen>(),
    );
  }
}

@TypedGoRoute<ChecklistAnalyticsRoutes>(
  name: RoutesNames.checklistAnalytics,
  path: '${RoutesNames.root}${RoutesNames.checklistAnalytics}',
)
class ChecklistAnalyticsRoutes extends GoRouteData
    with _$ChecklistAnalyticsRoutes {
  ChecklistAnalyticsRoutes();

  @override
  Widget build(BuildContext context, GoRouterState state) {
    return BlocProvider(
      create: (context) => sl<AnalyticsCubit>(),
      child: sl<ChecklistAnalyticsScreen>(),
    );
  }
}

@TypedGoRoute<SearchChecklistRoute>(
  name: RoutesNames.searchChecklist,
  path: '${RoutesNames.root}${RoutesNames.searchChecklist}',
)
class SearchChecklistRoute extends GoRouteData with _$SearchChecklistRoute {
  const SearchChecklistRoute();

  @override
  Widget build(BuildContext context, GoRouterState state) {
    return BlocProvider(
      create: (context) => sl<SearchChecklistCubit>(),
      child: sl<SearchChecklistScreen>(),
    );
  }
}

/* Guest Routes */
class GuestsRoute extends GoRouteData with _$GuestsRoute {
  const GuestsRoute();

  @override
  Widget build(BuildContext context, GoRouterState state) {
    return BlocProvider<GuestsCubit>(
      create: (context) => sl<GuestsCubit>(),
      child: sl<GuestsScreen>(),
    );
  }
}

@TypedGoRoute<CreateGuestRoutes>(
  name: RoutesNames.createGuest,
  path: '${RoutesNames.root}${RoutesNames.createGuest}',
)
class CreateGuestRoutes extends GoRouteData with _$CreateGuestRoutes {
  CreateGuestRoutes({this.id, this.firstName, this.lastName});

  final String? id;
  final String? firstName;
  final String? lastName;

  @override
  Widget build(BuildContext context, GoRouterState state) {
    return BlocProvider(
      create: (context) => sl<CreateGuestCubit>(),
      child: sl<CreateGuestScreen>(),
    );
  }
}

@TypedGoRoute<GuestAnalyticsRoutes>(
  name: RoutesNames.guestAnalytics,
  path: '${RoutesNames.root}${RoutesNames.guestAnalytics}',
)
class GuestAnalyticsRoutes extends GoRouteData with _$GuestAnalyticsRoutes {
  GuestAnalyticsRoutes();

  @override
  Widget build(BuildContext context, GoRouterState state) {
    return BlocProvider(
      create: (context) => sl<AnalyticsCubit>(),
      child: sl<GuestAnalyticsScreen>(),
    );
  }
}

@TypedGoRoute<SearchGuestRoute>(
  name: RoutesNames.searchGuest,
  path: '${RoutesNames.root}${RoutesNames.searchGuest}',
)
class SearchGuestRoute extends GoRouteData with _$SearchGuestRoute {
  const SearchGuestRoute();

  @override
  Widget build(BuildContext context, GoRouterState state) {
    return BlocProvider(
      create: (context) => sl<SearchGuestCubit>(),
      child: sl<SearchGuestScreen>(),
    );
  }
}

@TypedGoRoute<GuestGiftsRoute>(
  name: RoutesNames.guestGifts,
  path: '${RoutesNames.root}${RoutesNames.guestGifts}',
)
class GuestGiftsRoute extends GoRouteData with _$GuestGiftsRoute {
  const GuestGiftsRoute();

  @override
  Widget build(BuildContext context, GoRouterState state) {
    return BlocProvider(
      create: (context) => sl<GiftsCubit>(),
      child: sl<GiftsScreen>(),
    );
  }
}

/* Budget Routes */
class BudgetRoute extends GoRouteData with _$BudgetRoute {
  const BudgetRoute();

  @override
  Widget build(BuildContext context, GoRouterState state) {
    return BlocProvider(
      create: (context) => sl<BudgetCubit>(),
      child: sl<BudgetScreen>(),
    );
  }
}

@TypedGoRoute<CreateExpenseRoute>(
  name: RoutesNames.createExpense,
  path: '${RoutesNames.root}${RoutesNames.createExpense}',
)
class CreateExpenseRoute extends GoRouteData with _$CreateExpenseRoute {
  const CreateExpenseRoute({this.id, this.title});

  final String? id;
  final String? title;

  @override
  Widget build(BuildContext context, GoRouterState state) {
    return BlocProvider(
      create: (context) => sl<CreateExpenseCubit>(),
      child: sl<CreateExpenseScreen>(),
    );
  }
}

@TypedGoRoute<BudgetAnalyticsRoutes>(
  name: RoutesNames.budgetAnalytics,
  path: '${RoutesNames.root}${RoutesNames.budgetAnalytics}',
)
class BudgetAnalyticsRoutes extends GoRouteData with _$BudgetAnalyticsRoutes {
  BudgetAnalyticsRoutes();

  @override
  Widget build(BuildContext context, GoRouterState state) {
    return BlocProvider(
      create: (context) => sl<AnalyticsCubit>(),
      child: sl<BudgetAnalyticsScreen>(),
    );
  }
}

@TypedGoRoute<SearchBudgetRoute>(
  name: RoutesNames.searchBudget,
  path: '${RoutesNames.root}${RoutesNames.searchBudget}',
)
class SearchBudgetRoute extends GoRouteData with _$SearchBudgetRoute {
  const SearchBudgetRoute();

  @override
  Widget build(BuildContext context, GoRouterState state) {
    return BlocProvider(
      create: (context) => sl<SearchBudgetCubit>(),
      child: sl<SearchBudgetScreen>(),
    );
  }
}

/* Supplier Routes */
class SupplierRoute extends GoRouteData with _$SupplierRoute {
  const SupplierRoute();

  @override
  Widget build(BuildContext context, GoRouterState state) {
    return BlocProvider(
      create: (context) => sl<SupplierCubit>(),
      child: sl<SupplierScreen>(),
    );
  }
}

@TypedGoRoute<CreateSupplierRoute>(
  name: RoutesNames.createSupplier,
  path: '${RoutesNames.root}${RoutesNames.createSupplier}',
)
class CreateSupplierRoute extends GoRouteData with _$CreateSupplierRoute {
  const CreateSupplierRoute({this.id});

  final String? id;

  @override
  Widget build(BuildContext context, GoRouterState state) {
    return BlocProvider(
      create: (context) => sl<CreateSupplierCubit>(),
      child: sl<CreateSupplierScreen>(),
    );
  }
}

@TypedGoRoute<SupplierAnalyticsRoutes>(
  name: RoutesNames.supplierAnalytics,
  path: '${RoutesNames.root}${RoutesNames.supplierAnalytics}',
)
class SupplierAnalyticsRoutes extends GoRouteData
    with _$SupplierAnalyticsRoutes {
  SupplierAnalyticsRoutes();

  @override
  Widget build(BuildContext context, GoRouterState state) {
    return BlocProvider(
      create: (context) => sl<AnalyticsCubit>(),
      child: sl<SupplierAnalyticsScreen>(),
    );
  }
}

@TypedGoRoute<SearchSupplierRoute>(
  name: RoutesNames.searchSupplier,
  path: '${RoutesNames.root}${RoutesNames.searchSupplier}',
)
class SearchSupplierRoute extends GoRouteData with _$SearchSupplierRoute {
  SearchSupplierRoute();

  @override
  Widget build(BuildContext context, GoRouterState state) {
    return BlocProvider(
      create: (context) => sl<SearchSupplierCubit>(),
      child: sl<SearchSupplierScreen>(),
    );
  }
}

/* Countdown Routes */
@TypedGoRoute<CountdownRoute>(
  name: RoutesNames.countdown,
  path: '${RoutesNames.root}${RoutesNames.countdown}',
)
class CountdownRoute extends GoRouteData with _$CountdownRoute {
  CountdownRoute();

  @override
  Widget build(BuildContext context, GoRouterState state) {
    return BlocProvider(
      create: (context) => sl<CountdownCubit>(),
      child: sl<CountdownScreen>(),
    );
  }
}

@TypedGoRoute<CountdownTemplateRoute>(
  name: RoutesNames.countdownTemplate,
  path: '${RoutesNames.root}${RoutesNames.countdownTemplate}',
)
class CountdownTemplateRoute extends GoRouteData with _$CountdownTemplateRoute {
  const CountdownTemplateRoute({this.$extra});

  final TemplateType? $extra;

  @override
  Widget build(BuildContext context, GoRouterState state) {
    return BlocProvider(
      create: (context) => sl<CountdownTemplateCubit>(),
      child: sl<CountdownTemplateScreen>(),
    );
  }
}

@TypedGoRoute<CreateCountdownRoute>(
  name: RoutesNames.createCountdown,
  path: '${RoutesNames.root}${RoutesNames.createCountdown}',
)
class CreateCountdownRoute extends GoRouteData with _$CreateCountdownRoute {
  const CreateCountdownRoute({this.$extra});

  final Countdown? $extra;

  @override
  Widget build(BuildContext context, GoRouterState state) {
    return BlocProvider(
      create: (context) => sl<CreateCountdownCubit>(),
      child: sl<CreateCountdownScreen>(),
    );
  }
}

/* Timetable Routes */
@TypedGoRoute<TimetablesRoute>(
  name: RoutesNames.timetables,
  path: '${RoutesNames.root}${RoutesNames.timetables}',
)
class TimetablesRoute extends GoRouteData with _$TimetablesRoute {
  const TimetablesRoute();

  @override
  Widget build(BuildContext context, GoRouterState state) {
    return BlocProvider(
      create: (context) => sl<TimetablesCubit>(),
      child: sl<TimetablesScreen>(),
    );
  }
}

@TypedGoRoute<CreateTimetableRoute>(
  name: RoutesNames.createTimetable,
  path: '${RoutesNames.root}${RoutesNames.createTimetable}',
)
class CreateTimetableRoute extends GoRouteData with _$CreateTimetableRoute {
  const CreateTimetableRoute({this.$extra});

  final Timetable? $extra;

  @override
  Widget build(BuildContext context, GoRouterState state) {
    return BlocProvider(
      create: (context) => sl<CreateTimetableCubit>(),
      child: sl<CreateTimetableScreen>(),
    );
  }
}

@TypedGoRoute<TimetableDetailsRoute>(
  name: RoutesNames.timetableDetails,
  path: '${RoutesNames.root}${RoutesNames.timetableDetails}',
)
class TimetableDetailsRoute extends GoRouteData with _$TimetableDetailsRoute {
  const TimetableDetailsRoute({this.id});

  final String? id;

  @override
  Widget build(BuildContext context, GoRouterState state) {
    return BlocProvider(
      create: (context) => sl<TimetableDetailsCubit>(),
      child: sl<TimetableDetailsScreen>(),
    );
  }
}
