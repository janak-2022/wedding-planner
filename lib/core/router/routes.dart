import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:perfect_wedding_planner/index.dart';

class Routes {
  Routes._();

  static final Routes _instance = Routes._();

  factory Routes() => _instance;

  final scaffoldKey = GlobalKey<ScaffoldMessengerState>();

  late final router = GoRouter(
    initialLocation: '${RoutesNames.root}${RoutesNames.splash}',
    routes: $appRoutes,
    refreshListenable: GoRouterRefreshStream([
      sl<AuthCubit>().stream,
      sl<ProfileCubit>().stream,
    ]),
    redirect: (context, state) {
      state.logger.fine('ROUTE: ${state.matchedLocation}');

      final aCubit = sl<AuthCubit>();
      final pCubit = sl<ProfileCubit>();

      final protectedRoutes = [
        '${RoutesNames.root}${RoutesNames.home}',
        '${RoutesNames.root}${RoutesNames.checklist}',
        '${RoutesNames.root}${RoutesNames.guests}',
        '${RoutesNames.root}${RoutesNames.budget}',
        '${RoutesNames.root}${RoutesNames.supplier}',
        '${RoutesNames.root}${RoutesNames.profile}',
      ];

 /*     return SplashRoute().location;*/

      return aCubit.state.maybeWhen(
        unauthenticated: (initial) {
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
        authenticated:
            () => pCubit.state.maybeWhen(
              initial: () {
                WidgetsBinding.instance.addPostFrameCallback((_) {
                  pCubit.getProfile();
                });
                return null;
              },
              loading: () => null,
              success: (data) {
                logger.fine(data);
                if (_isInitialRoute(state.matchedLocation)) {
                  /*if (!data.weddingCreated && data.weddings.isEmpty) {
                    return OnboardingQuestionsRoute().location;
                  }*/
                  return OnboardingQuestionsRoute().location;
                 // return const HomeRoute().location;
                }

                return null;
              },
              failed: (message) {
                if (state.matchedLocation == const SplashRoute().location) {
                  //
                  return const LoginRoute().location;
                }
                if (state.matchedLocation == const LoginRoute().location) {
                  //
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
      const LoginRoute().location,
      const SplashRoute().location,
      const PhoneVerifyRoute().location,
      const OnboardingQuestionsRoute().location,
    }.contains(location);
  }
}
