import 'package:material_ui/material_ui.dart';
import 'package:news_app/core/provider/setting_provider.dart';
import 'package:news_app/core/theme/app_theme.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    final SettingProvider settings = SettingProvider();
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      locale: Locale(settings.currentLanguage),
      themeMode: settings.currentThem,
      t
  
    );
  }
}
