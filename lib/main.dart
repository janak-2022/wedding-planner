import 'package:flutter/material.dart';
import 'package:perfect_wedding_planner/core/di/dependency_injection.dart';
import 'package:perfect_wedding_planner/core/router/app_router.dart';
import 'package:perfect_wedding_planner/core/theme/app_theme.dart';
import 'package:flutter/services.dart';
import 'package:flutter/foundation.dart';
import 'package:perfect_wedding_planner/core/utils/platform_utils.dart';
import 'package:url_strategy/url_strategy.dart' if (dart.library.html) 'package:url_strategy/url_strategy.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  
  // Configure URL strategy for web
  if (kIsWeb) {
    setPathUrlStrategy();
  }
  
  // Set preferred orientations (mobile only)
  if (PlatformUtils.isMobile) {
    await SystemChrome.setPreferredOrientations([
      DeviceOrientation.portraitUp,
      DeviceOrientation.portraitDown,
    ]);
  }
  
  // Initialize dependencies
  await initDependencies();
  
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    final appRouter = getIt<AppRouter>();
    
    return MaterialApp.router(
      title: 'Perfect Wedding Planner',
      theme: AppTheme.lightTheme,
      darkTheme: AppTheme.darkTheme,
      themeMode: ThemeMode.light, // Default to light theme
      debugShowCheckedModeBanner: false,
      routerConfig: appRouter.router,
      // Web-specific configurations
      builder: (context, child) {
        return MediaQuery(
          data: MediaQuery.of(context).copyWith(
            // Ensure text scaling doesn't break layout on web
            textScaler: TextScaler.linear(
              MediaQuery.of(context).textScaler.scale(1.0).clamp(0.8, 1.2),
            ),
          ),
          child: child!,
        );
      },
    );
  }
}