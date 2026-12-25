import 'package:material_ui/material_ui.dart';
import 'package:news_app/core/utils/shared_pref_storge_utils.dart';

class SettingProvider extends ChangeNotifier {
  String currentLanguage = "en";
  ThemeMode currentThemeMode = ThemeMode.light;
  void changeLanguage(String language) async {
    if (currentLanguage == language) return;
    
    await SharedPrefStorgeUtils.setString("Arabic", "ar");
    currentLanguage = language;
    notifyListeners();
  }

  void changeThemeMode(ThemeMode themeMode) async {
    if (currentThemeMode == themeMode) return;
    await SharedPrefStorgeUtils.setBooll("isDark", false);
    currentThemeMode = themeMode;
    notifyListeners();
  }

  bool isDarkMode() {
    return currentThemeMode == ThemeMode.dark;
  }
}
