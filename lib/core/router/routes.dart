import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:perfect_wedding_planner/index.dart';

class Routes {
  // Private constructor
  Routes._();

  // Singleton instance
  static final Routes _instance = Routes._();

  // Getter to access the instance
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

      final protectedRoutes = ['${RoutesNames.root}${RoutesNames.profile}'];

      return aCubit.state.maybeWhen(
        // If user is unauthenticated
        unauthenticated: (initial) {
          // If user is on Splash Screen, redirect them to the login Screen
          if (initial != null) {
            if (!initial.isIntroCompleted) {
              return LandingRoute().location;
            }
            if (!initial.isCurrencyUpdated) {
              //return const CurrencyRoute().location;
            }
          }
          if (state.matchedLocation == const SplashRoute().location) {
            return const LoginRoute().location;
          }
          // If user tries to access protected routes while unauthenticated, redirect to login
          if (protectedRoutes.contains(state.matchedLocation)) {
            return const LoginRoute().location;
          }
          return null; // Stay on the current screen for other cases
        },
        authenticated:
            () => pCubit.state.maybeWhen(
              // When profile is in initial state, fetch profile and stay on the current screen
              initial: () {
                // Fetch profile when authenticated
                WidgetsBinding.instance.addPostFrameCallback((_) {
                  pCubit.getProfile();
                });
                return null;
              },
              // If profile is still loading, stay on the current screen
              loading: () => null,
              // Once profile loads successfully
              success: (data) {
                // Redirect from login and splash screens to Home
                if (_isInitialRoute(state.matchedLocation)) {
                  //return const HomeRoute().location;
                }

                return null;
              },
              failed: (message) {
                // Redirect to Landing if user is still on Splash
                if (state.matchedLocation == const SplashRoute().location) {
                  pCubit.onLogout(context);
                  return const LoginRoute().location;
                }
                if (state.matchedLocation == const LoginRoute().location) {
                  pCubit.onLogout(context);
                }
                return null; // Stay on the current screen if already inside the app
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
    }.contains(location);
  }
}
