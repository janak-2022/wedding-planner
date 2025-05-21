import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:perfect_wedding_planner/index.dart';

part 'router_builder.g.dart';

const String pDialCode = 'dialCode';
const String pMobile = 'mobile';

class RoutesNames {
  static const String root = '/';
  static const String splash = 'splash';
  static const String landing = 'landing';
  static const String currency = 'currency';
  static const String login = 'login';
  static const String profile = 'profile';
  static const String register = "register";
  static const String phoneNumber = "phone-number";
  static const String phoneVerify = "phone-verify";
  static const String questionnaire = "questionnaire";
}

@TypedGoRoute<SplashRoute>(
  name: RoutesNames.splash,
  path: '${RoutesNames.root}${RoutesNames.splash}',
)
class SplashRoute extends GoRouteData {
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
class LandingRoute extends GoRouteData {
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
class CurrencyRoute extends GoRouteData {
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
class LoginRoute extends GoRouteData {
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
class RegisterRoute extends GoRouteData {
  const RegisterRoute();

  @override
  Widget build(BuildContext context, GoRouterState state) {
    return sl<RegisterScreen>();
  }
}

@TypedGoRoute<PhoneNumberRoute>(
  name: RoutesNames.phoneNumber,
  path: '${RoutesNames.root}${RoutesNames.phoneNumber}',
)
class PhoneNumberRoute extends GoRouteData {
  const PhoneNumberRoute();

  @override
  Widget build(BuildContext context, GoRouterState state) {
    return sl<PhoneNumberScreen>();
  }
}

@TypedGoRoute<PhoneVerifyRoute>(
  name: RoutesNames.phoneVerify,
  path:
      '${RoutesNames.root}${RoutesNames.phoneVerify}/:${pDialCode}/:${pMobile}',
)
class PhoneVerifyRoute extends GoRouteData {
  const PhoneVerifyRoute({this.dialCode, this.mobile});

  final String? dialCode;
  final String? mobile;

  @override
  Widget build(BuildContext context, GoRouterState state) {
    return sl<PhoneVerifyScreen>();
  }
}

@TypedGoRoute<QuestionnaireRoute>(
  name: RoutesNames.questionnaire,
  path: '${RoutesNames.root}${RoutesNames.questionnaire}',
)
class QuestionnaireRoute extends GoRouteData {
  const QuestionnaireRoute();

  @override
  Widget build(BuildContext context, GoRouterState state) {
    return BlocProvider(
      create: (context) => sl<QuestionnaireCubit>(),
      child: sl<QuestionnaireScreen>(),
    );
  }
}