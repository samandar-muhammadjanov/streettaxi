import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'utils/app_theme.dart';
import 'utils/app_router.dart';
import 'utils/app_strings.dart';
import 'services/static_data_service.dart';

void main() {
  runApp(const StreetTaxiApp());
}

class StreetTaxiApp extends StatelessWidget {
  const StreetTaxiApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        Provider<StaticDataService>(
          create: (_) => StaticDataService(),
        ),
      ],
      child: MaterialApp.router(
        title: AppStrings.appName,
        theme: AppTheme.lightTheme,
        localizationsDelegates: const [
          GlobalMaterialLocalizations.delegate,
          GlobalWidgetsLocalizations.delegate,
          GlobalCupertinoLocalizations.delegate,
        ],
        supportedLocales: const [
          Locale('uz', 'UZ'),
          Locale('ru', 'RU'),
        ],
        locale: const Locale('uz', 'UZ'),
        routerConfig: AppRouter.router,
        debugShowCheckedModeBanner: false,
      ),
    );
  }
}