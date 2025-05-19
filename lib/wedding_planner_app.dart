import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:perfect_wedding_planner/index.dart';

class WeddingPlannerApp extends StatelessWidget {
  const WeddingPlannerApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(
          lazy: false,
          create: (context) => sl<LocaleCubit>()..init(),
        ),
        BlocProvider(
          lazy: false,
          create: (context) {
            final themeCubit = ThemeCubit(context);
            registerThemeCubit(themeCubit);
            return themeCubit;
          },
        ),
        BlocProvider(lazy: false, create: (context) => sl<AuthCubit>()..init()),
        BlocProvider(lazy: false, create: (context) => sl<ProfileCubit>()),
      ],
      child: BlocBuilder<LocaleCubit, LocaleState>(
        builder: (context, state) {
          return BlocBuilder<ThemeCubit, ThemeData>(
            builder: (context, state) {
              return MaterialApp.router(
                scaffoldMessengerKey: Routes().scaffoldKey,
                scrollBehavior: const MaterialScrollBehavior().copyWith(
                  dragDevices: {
                    PointerDeviceKind.mouse,
                    PointerDeviceKind.touch,
                  },
                ),
                debugShowCheckedModeBanner: false,
                onGenerateTitle: (context) => context.strings.appName,
                theme: state,
                locale: context.read<LocaleCubit>().locale,
                localizationsDelegates: AppLocalization.delegates,
                supportedLocales: AppLocalization.supportedLanguages.map(
                  (e) => e.locale,
                ),
                routerConfig: Routes().router,
              );
            },
          );
        },
      ),
    );
  }
}
