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
          create: (context) => registerThemeCubit(context),
        ),
        BlocProvider(lazy: false, create: (context) => sl<AuthCubit>()..init()),
        BlocProvider(lazy: false, create: (context) => sl<ProfileCubit>()),
        BlocProvider(lazy: false, create: (context) => sl<TagCubit>()),
        BlocProvider(lazy: false, create: (context) => sl<TableCubit>()),
        BlocProvider(lazy: false, create: (context) => sl<TaskCubit>()),
        BlocProvider(lazy: false, create: (context) => sl<MenuCubit>()),
        BlocProvider(lazy: false, create: (context) => sl<EventCubit>()),
        BlocProvider(lazy: false, create: (context) => sl<RelationshipCubit>()),
        BlocProvider(
          lazy: false,
          create: (context) => sl<AccommodationCubit>(),
        ),
      ],
      child: Builder(
        builder: (context) {
          final tCubit = context.watch<ThemeCubit>();
          final lCubit = context.watch<LocaleCubit>();

          return MaterialApp.router(
            scrollBehavior: const MaterialScrollBehavior().copyWith(
              dragDevices: {PointerDeviceKind.mouse, PointerDeviceKind.touch},
            ),
            debugShowCheckedModeBanner: false,
            onGenerateTitle: (context) => context.strings.appName,
            theme: tCubit.state,
            locale: lCubit.locale,
            localizationsDelegates: AppLocalization.delegates,
            supportedLocales: AppLocalization.supportedLanguages.map(
              (e) => e.locale,
            ),
            routerConfig: Routes().router,
          );
        },
      ),
    );
  }
}
