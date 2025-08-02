 import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

import 'core/di/service_locator.dart';
import 'core/services/deep_link_service.dart';
import 'dependencies/service_locator.dart';
import 'routes/app_routes.dart';
import 'routes/route_names.dart';

// final GlobalKey<NavigatorState> navigatorKey = GlobalKey<NavigatorState>();
// late DeepLinkService deepLinkService;

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await EasyLocalization.ensureInitialized();

  initServiceLocator();
  setupLocator(); // Dependency Injection

  runApp(
    EasyLocalization(
      supportedLocales: [Locale('en'), Locale('hi')],
      path: 'lib/l10n',
      fallbackLocale: Locale('en'),
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  @override
  void initState() {
    super.initState();

    // deepLinkService = DeepLinkService(navigatorKey: navigatorKey);
    // deepLinkService.init();
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      //navigatorKey: navigatorKey, // Needed for Deep Links
      locale: context.locale,
      supportedLocales: context.supportedLocales,
      localizationsDelegates: context.localizationDelegates,
      debugShowCheckedModeBanner: false,
      title: 'PlayNiya',
      theme: ThemeData.dark(),
      onGenerateRoute: AppRoutes.onGenerateRoute,
      initialRoute: RouteNames.splash,
    );
  }
}
