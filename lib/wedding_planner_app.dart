import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:perfect_wedding_planner/index.dart';

class WeddingPlannerApp extends StatefulWidget {
  const WeddingPlannerApp({super.key});

  @override
  State<WeddingPlannerApp> createState() => _WeddingPlannerAppState();
}

class _WeddingPlannerAppState extends State<WeddingPlannerApp> {
  @override
  void initState() {
    super.initState();
    ShareHelper.instance.init(context);
    sl<AppLinkService>().init();
  }

  @override
  void dispose() {
    sl<AppLinkService>().dispose();

    super.dispose();
  }

  BlocProvider _createBloc<T extends Cubit<Object>>(T Function() create) {
    return BlocProvider<T>(lazy: false, create: (context) => create());
  }

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        _createBloc(() => sl<LocaleCubit>()..init()),
        _createBloc(() => registerThemeCubit(context)),
        _createBloc(() => sl<AuthCubit>()),
        _createBloc(() => sl<ProfileCubit>()),
        _createBloc(() => sl<TagCubit>()),
        _createBloc(() => sl<TableCubit>()),
        _createBloc(() => sl<UsersCubit>()),
        _createBloc(() => sl<MenuCubit>()),
        _createBloc(() => sl<EventCubit>()),
        _createBloc(() => sl<RelationshipCubit>()),
        _createBloc(() => sl<AccommodationCubit>()),
        _createBloc(() => sl<CategoriesCubit>()),
        _createBloc(() => sl<SubscriptionCubit>()..init(context)),
      ],
      child: Builder(
        builder: (context) {
          final lCubit = context.watch<LocaleCubit>();
          final tCubit = context.watch<ThemeCubit>();

          return MaterialApp.router(
            scaffoldMessengerKey: SnackBarHelper.instance.key,
            scrollBehavior: const MaterialScrollBehavior().copyWith(
              dragDevices: {PointerDeviceKind.mouse, PointerDeviceKind.touch},
            ),
            debugShowCheckedModeBanner: false,
            onGenerateTitle: (context) => context.strings.appName,
            theme: tCubit.state,
            locale: lCubit.state,
            localizationsDelegates: AppLocalization.delegates,
            supportedLocales: AppLocalization.supportedLanguages.map(
              (e) => e.locale,
            ),
            routerConfig: Routes().router,
            builder: (context, child) => GestureDetector(
              onTap: () => FocusScope.of(context).unfocus(),
              behavior: HitTestBehavior.opaque,
              child: child ?? const SizedBox.shrink(),
            ),
          );
        },
      ),
    );
  }
}
