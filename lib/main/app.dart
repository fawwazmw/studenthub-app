import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_localizations/flutter_localizations.dart';

import '../routes/app_route.dart';
import '../shared/domain/providers/dio_network_service_provider.dart';
import '../shared/domain/providers/language_provider.dart';
import '../shared/domain/providers/theme_provider.dart';
import '../shared/theme/app_theme.dart';
import '../shared/l10n/app_localizations.dart';
import 'app_env.dart';
import 'observers.dart';

// Saber Editor imports
import '../features/saber_editor/data/prefs.dart';
import '../features/saber_editor/data/file_manager/file_manager.dart';
import '../features/saber_editor/data/flavor_config.dart';

Future<void> mainCommon(AppEnvironment env) async {
  WidgetsFlutterBinding.ensureInitialized();
  
  // Initialize FlavorConfig first before any Saber components
  FlavorConfig.setup(
    flavor: 'studenthub',
    appStore: '',
    shouldCheckForUpdatesByDefault: false,
    dirty: false,
  );
  
  // Initialize Saber Editor components
  await Prefs.init();
  await FileManager.init();
  
  // Instantiate router
  final appRouter = AppRouter();

  runApp(
    ProviderScope(
      observers: const [LoggerObserver()],
      overrides: [
        envInfoProvider.overrideWithValue(EnvInfo(env)),
      ],
      child: AppRoot(router: appRouter),
    ),
  );
}

class AppRoot extends ConsumerWidget {
  final AppRouter router;
  const AppRoot({super.key, required this.router});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final locale = ref.watch(languageProvider);
    final themeMode = ref.watch(themeModeProvider);
    
    return MaterialApp.router(
      debugShowCheckedModeBanner: false,
      title: 'StudentHub',
      theme: AppTheme.light,
      darkTheme: AppTheme.dark,
      themeMode: themeMode,
      routerDelegate: router.delegate(navigatorObservers: () => [AutoRouteObserver()]),
      routeInformationParser: router.defaultRouteParser(),
      locale: locale,
      supportedLocales: const [Locale('en'), Locale('id')],
      localizationsDelegates: const [
        AppLocalizationsDelegate(),
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
    );
  }
}
