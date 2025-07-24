import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:perfect_wedding_planner/index.dart';

class Routes {
  Routes._();

  static final Routes _instance = Routes._();

  factory Routes() => _instance;

  final scaffoldKey = GlobalKey<ScaffoldState>();

  final isBottomNavVisible = ValueNotifier(true);

  late final router = GoRouter(
    initialLocation: '${RoutesNames.root}${RoutesNames.splash}',
    routes: $appRoutes,
    refreshListenable: GoRouterRefreshStream([
      sl<AuthCubit>().stream,
      sl<ProfileCubit>().stream,
      sl<RouterStateNotifier>().stream,
    ]),
    redirect: (context, state) {
      logger.fine('ROUTE: ${state.uri}');

      final aCubit = sl<AuthCubit>();
      final pCubit = sl<ProfileCubit>();

      logger.fine('AUTH: ${aCubit.state}');
      logger.fine('PROFILE: ${pCubit.state}');

      final protectedRoutes = [
        '${RoutesNames.root}${RoutesNames.home}',

        '${RoutesNames.root}${RoutesNames.checklist}',
        '${RoutesNames.root}${RoutesNames.createChecklist}',
        '${RoutesNames.root}${RoutesNames.checklistAnalytics}',
        '${RoutesNames.root}${RoutesNames.searchChecklist}',

        '${RoutesNames.root}${RoutesNames.guests}',
        '${RoutesNames.root}${RoutesNames.createGuest}',
        '${RoutesNames.root}${RoutesNames.guestAnalytics}',
        '${RoutesNames.root}${RoutesNames.searchGuest}',

        '${RoutesNames.root}${RoutesNames.budget}',
        '${RoutesNames.root}${RoutesNames.createExpense}',
        '${RoutesNames.root}${RoutesNames.budgetAnalytics}',
        '${RoutesNames.root}${RoutesNames.searchBudget}',

        '${RoutesNames.root}${RoutesNames.supplier}',
        '${RoutesNames.root}${RoutesNames.createSupplier}',
        '${RoutesNames.root}${RoutesNames.supplierAnalytics}',
        '${RoutesNames.root}${RoutesNames.searchSupplier}',

        '${RoutesNames.root}${RoutesNames.profile}',
        '${RoutesNames.root}${RoutesNames.imageView}',
        '${RoutesNames.root}${RoutesNames.categories}',
        '${RoutesNames.root}${RoutesNames.createCategories}',
      ];

      return aCubit.state.maybeWhen(
        initial: () => const SplashRoute().location,
        failed: (initial) {
          if (state.matchedLocation.contains(RoutesNames.invite)) {
            final code = state.uri.queryParameters[pCode];
            aCubit.invitationCode.text = code ?? '';
          }

          if (initial != null) {
            if (!initial.isIntroCompleted) {
              return const LandingRoute().location;
            }
            if (!initial.isCurrencyUpdated) {
              return const CurrencyRoute().location;
            }
          }
          if (state.matchedLocation == const SplashRoute().location ||
              state.matchedLocation == const CurrencyRoute().location ||
              protectedRoutes.contains(state.matchedLocation)) {
            return const LoginRoute().location;
          }

          if (state.matchedLocation.contains(RoutesNames.invite)) {
            return LoginRoute().location;
          }

          return null;
        },
        success: () => pCubit.state.maybeWhen(
          initial: () {
            WidgetsBinding.instance.addPostFrameCallback((_) {
              pCubit.getProfile();
            });
            return null;
          },
          loading: () => null,
          success: (data) {
            if (_isInitialRoute(state.matchedLocation)) {
              if (!data.weddingCreated && data.weddings.isEmpty) {
                return const OnboardingQuestionsRoute().location;
              }

              _initializeCubits(context);
              return const HomeRoute().location;
            }

            context.read<LocaleCubit>().changeLocale(
              context,
              data.getLanguage(),
            );

            return null;
          },
          failed: (message) {
            if (state.matchedLocation == const SplashRoute().location) {
              pCubit.onPerformLogout(context);
              return const LoginRoute().location;
            }
            return null;
          },
          orElse: () => null,
        ),
        orElse: () => null,
      );
    },
  );

  bool _isInitialRoute(String location) {
    return {
      RoutesNames.splash,
      RoutesNames.login,
      RoutesNames.phoneVerify,
      RoutesNames.onboardingQuestions,
    }.map((path) => '${RoutesNames.root}$path').contains(location);
  }

  Future<void> _initializeCubits(BuildContext context) async {
    await Future.wait([
      context.read<TableCubit>().init(),
      context.read<MenuCubit>().init(),
      context.read<EventCubit>().init(),
      context.read<RelationshipCubit>().init(),
      context.read<AccommodationCubit>().init(),
      context.read<TagCubit>().init(),
      context.read<UsersCubit>().init(),
      context.read<CategoriesCubit>().init(),
    ]);
  }
}
