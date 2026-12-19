import 'package:material_ui/material_ui.dart';

class SettingProvider extends ChangeNotifier{
  String currentLanguage = "en";
  ThemeMode currentThemeMode = ThemeMode.light;
  void changeLanguage(String language) {
   if(currentLanguage == language) return;
   currentLanguage = language;
    notifyListeners();
  }
  void changeThemeMode(ThemeMode themeMode) {
    if(currentThemeMode == themeMode) return;
    currentThemeMode = themeMode;
    notifyListeners();
  }

   bool isDarkMode() {
    return currentThemeMode == ThemeMode.dark;
  }
}
