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
      state.logger.fine('ROUTE: ${state.matchedLocation}');

      final aCubit = sl<AuthCubit>();
      final pCubit = sl<ProfileCubit>();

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
        initial: () {
          WidgetsBinding.instance.addPostFrameCallback((_) async {
            await aCubit.init();
          });
          return null;
        },
        failed: (initial) {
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

          return null;
        },
        success: () => pCubit.state.maybeWhen(
          initial: () {
            WidgetsBinding.instance.addPostFrameCallback((_) async {
              await pCubit.getProfile();
            });
            return null;
          },
          loading: () => null,
          success: (data) {
            if (_isInitialRoute(state.matchedLocation)) {
              if (!data.weddingCreated && data.weddings.isEmpty) {
                return OnboardingQuestionsRoute().location;
              }

              unawaited(context.read<TableCubit>().init());
              unawaited(context.read<MenuCubit>().init());
              unawaited(context.read<EventCubit>().init());
              unawaited(context.read<RelationshipCubit>().init());
              unawaited(context.read<AccommodationCubit>().init());
              unawaited(context.read<TagCubit>().init());
              unawaited(context.read<UsersCubit>().init());
              unawaited(context.read<CategoriesCubit>().init());

              return const HomeRoute().location;
            }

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
      '${RoutesNames.root}${RoutesNames.splash}',
      '${RoutesNames.root}${RoutesNames.login}',
      '${RoutesNames.root}${RoutesNames.phoneVerify}',
      '${RoutesNames.root}${RoutesNames.onboardingQuestions}',
    }.contains(location);
  }
}
