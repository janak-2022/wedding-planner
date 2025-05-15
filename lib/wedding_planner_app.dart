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
        BlocProvider(lazy: false, create: (context) => sl<AuthCubit>()..init()),
        BlocProvider(lazy: false, create: (context) => sl<ProfileCubit>()),
      ],
      child: BlocBuilder<LocaleCubit, LocaleState>(
        builder:
            (context, state) => MaterialApp.router(
              scaffoldMessengerKey: Routes().scaffoldKey,
              theme: AppTheme().getLightTheme(context),
              darkTheme: AppTheme().getLightTheme(context),
              scrollBehavior: const MaterialScrollBehavior().copyWith(
                dragDevices: {PointerDeviceKind.mouse, PointerDeviceKind.touch},
              ),
              debugShowCheckedModeBanner: false,
              onGenerateTitle: (context) => context.strings.appName,
              locale: context.read<LocaleCubit>().locale,
              localizationsDelegates: AppLocalization.delegates,
              supportedLocales: AppLocalization.supportedLocales,
              routerConfig: Routes().router,
            ),
      ),
    );
  }
}
