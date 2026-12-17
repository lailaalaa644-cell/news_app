import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

abstract class AppColors {
  /// Shared / Overlay colors
  static const Color white = Color(0xFFFFFFFF);
  static const Color black = Color(0xFF000000);
  static const Color greyLight = Color(0xFFD9D9D9);
  static const Color greyMedium = Color(0xFFA0A0A0);
  static const Color greyDark = Color(0xFF808080);

  static const Color blackOverlay80 = Color(
    0x80000000,
  ); // #00000080 (50% opacity)
  static const Color darkOverlay8F = Color(
    0x8F121212,
  ); // #1212128F (~56% opacity)
  static const Color whiteOverlay80 = Color(
    0x80FFFFFF,
  ); // #FFFFFF80 (50% opacity)

  /// Light theme colors
  static const Color primaryColor = Color(0xFF171717);
  static const Color scaffoldColor = Color(0xFFFFFFFF);
  static const Color mainTextColor = Color(0xFF171717);
  static const Color secTextColor = Color(0xFF808080);
  static const Color cardColor = Color(0xFFFFFFFF);
  static const Color inputColor = Color(0xFFFFFFFF);
  static const Color borderColor = Color(0xFFD9D9D9);
  static const Color iconColor = Color(0xFF171717);
  static const Color mutedIconColor = Color(0xFFA0A0A0);
  static const Color overlayColor = Color(0x80000000);

  /// Dark theme colors
  static const Color primaryDarkColor = Color(0xFFFFFFFF);
  static const Color scaffoldDarkColor = Color(0xFF171717);
  static const Color mainTextDarkColor = Color(0xFFFFFFFF);
  static const Color secTextDarkColor = Color(0xFFA0A0A0);
  static const Color cardDarkColor = Color(0xFF171717);
  static const Color inputDarkColor = Color(0xFF171717);
  static const Color borderDarkColor = Color(0xFF808080);
  static const Color iconDarkColor = Color(0xFFFFFFFF);
  static const Color mutedIconDarkColor = Color(0xFF808080);
  static const Color overlayDarkColor = Color(0x8F121212);

  // static bool _isDark(BuildContext context) =>
  //     Provider.of<SettingProvider>(context).isDarkMode();

  // static Color getPrimaryColor(BuildContext context) =>
  //     _isDark(context) ? primaryDarkColor : primaryColor;

  // static Color getScaffoldColor(BuildContext context) =>
  //     _isDark(context) ? scaffoldDarkColor : scaffoldColor;

  // static Color getMainTextColor(BuildContext context) =>
  //     _isDark(context) ? mainTextDarkColor : mainTextColor;

  // static Color getSecTextColor(BuildContext context) =>
  //     _isDark(context) ? secTextDarkColor : secTextColor;

  // static Color getCardColor(BuildContext context) =>
  //     _isDark(context) ? cardDarkColor : cardColor;

  // static Color getInputColor(BuildContext context) =>
  //     _isDark(context) ? inputDarkColor : inputColor;

  // static Color getBorderColor(BuildContext context) =>
  //     _isDark(context) ? borderDarkColor : borderColor;

  // static Color getIconColor(BuildContext context) =>
  //     _isDark(context) ? iconDarkColor : iconColor;

  // static Color getMutedIconColor(BuildContext context) =>
  //     _isDark(context) ? mutedIconDarkColor : mutedIconDarkColor;

  // static Color getOverlayColor(BuildContext context) =>
  //     _isDark(context) ? overlayDarkColor : overlayColor;
}
