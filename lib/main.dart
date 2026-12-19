import 'package:material_ui/material_ui.dart';
import 'package:news_app/core/l10n/app_localizations.dart';
import 'package:news_app/core/provider/setting_provider.dart';
import 'package:news_app/core/routes/app_route_name.dart';
import 'package:news_app/core/routes/gen_routes.dart';
import 'package:news_app/core/theme/app_theme.dart';

import 'package:provider/provider.dart';
import 'package:flutter_localizations/flutter_localizations.dart'
    hide GlobalMaterialLocalizations;

void main() {
  runApp(
    ChangeNotifierProvider(
      create: (context) => SettingProvider(),
      child: MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    final settings = Provider.of<SettingProvider>(context);
    return MaterialApp(
      initialRoute: AppRouteName.splash,
      onGenerateRoute: onGenerateRoute,
      debugShowCheckedModeBanner: false,
      locale: Locale(settings.currentLanguage),
      themeMode: settings.currentThemeMode,
      theme: AppTheme.lightTheme,
      darkTheme: AppTheme.darkTheme,
      localizationsDelegates: [
        ...AppLocalizations.localizationsDelegates,
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      supportedLocales: AppLocalizations.supportedLocales,
    );
  }
}
