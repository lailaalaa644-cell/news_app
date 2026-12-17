import 'package:flutter/material.dart';
import 'package:news_app/core/theme/app_colors.dart';


abstract class AppTheme {
  static ThemeData get lightTheme => ThemeData(
    useMaterial3: true,
    brightness: Brightness.light,
    scaffoldBackgroundColor: AppColors.scaffoldColor,
    canvasColor: AppColors.scaffoldColor,
    primaryColor: AppColors.primaryColor,
    colorScheme: const ColorScheme.light(
      primary: AppColors.primaryColor,
      onPrimary: AppColors.white,
      secondary: AppColors.greyDark,
      onSecondary: AppColors.white,
      surface: AppColors.scaffoldColor,
      onSurface: AppColors.mainTextColor,
      outline: AppColors.borderColor,
    ),
    appBarTheme: const AppBarTheme(
      backgroundColor: AppColors.scaffoldColor,
      foregroundColor: AppColors.mainTextColor,
      surfaceTintColor: Colors.transparent,
      elevation: 0,
      centerTitle: true,
      iconTheme: IconThemeData(
        color: AppColors.iconColor,
        size: 24,
      ),
      titleTextStyle: TextStyle(
        color: AppColors.mainTextColor,
        fontSize: 18,
        fontWeight: FontWeight.w600,
      ),
    ),
    iconTheme: const IconThemeData(
      color: AppColors.iconColor,
      size: 24,
    ),
    drawerTheme: const DrawerThemeData(
      backgroundColor: AppColors.scaffoldColor,
      surfaceTintColor: Colors.transparent,
    ),
    cardTheme: CardThemeData(
      color: AppColors.cardColor,
      surfaceTintColor: Colors.transparent,
      elevation: 0,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
        side: const BorderSide(
          color: AppColors.borderColor,
          width: 1,
        ),
      ),
    ),
    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: AppColors.inputColor,
      hintStyle: const TextStyle(
        color: AppColors.secTextColor,
        fontSize: 14,
      ),
      prefixIconColor: AppColors.mutedIconColor,
      suffixIconColor: AppColors.mutedIconColor,
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(color: AppColors.borderColor),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(color: AppColors.borderColor),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(color: AppColors.primaryColor, width: 1.4),
      ),
    ),
    dividerTheme: const DividerThemeData(
      color: AppColors.borderColor,
      thickness: 1,
    ),
    textTheme: _buildTextTheme(
      mainColor: AppColors.mainTextColor,
      secColor: AppColors.secTextColor,
    ),
  );

 static ThemeData get darkTheme => ThemeData(
    useMaterial3: true,
    brightness: Brightness.dark,
    scaffoldBackgroundColor: AppColors.scaffoldDarkColor,
    canvasColor: AppColors.scaffoldDarkColor,
    primaryColor: AppColors.primaryDarkColor,
    colorScheme: const ColorScheme.dark(
      primary: AppColors.primaryDarkColor,
      onPrimary: AppColors.scaffoldDarkColor,
      secondary: AppColors.greyMedium,
      onSecondary: AppColors.scaffoldDarkColor,
      surface: AppColors.scaffoldDarkColor,
      onSurface: AppColors.mainTextDarkColor,
      outline: AppColors.borderDarkColor,
    ),
    appBarTheme: const AppBarTheme(
      backgroundColor: AppColors.scaffoldDarkColor,
      foregroundColor: AppColors.mainTextDarkColor,
      surfaceTintColor: Colors.transparent,
      elevation: 0,
      centerTitle: true,
      iconTheme: IconThemeData(
        color: AppColors.iconDarkColor,
        size: 24,
      ),
      titleTextStyle: TextStyle(
        color: AppColors.mainTextDarkColor,
        fontSize: 18,
        fontWeight: FontWeight.w600,
      ),
    ),
    iconTheme: const IconThemeData(
      color: AppColors.iconDarkColor,
      size: 24,
    ),
    drawerTheme: const DrawerThemeData(
      backgroundColor: AppColors.scaffoldDarkColor,
      surfaceTintColor: Colors.transparent,
    ),
    cardTheme: CardThemeData(
      color: AppColors.cardDarkColor,
      surfaceTintColor: Colors.transparent,
      elevation: 0,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
        side: const BorderSide(
          color: AppColors.borderDarkColor,
          width: 1,
        ),
      ),
    ),
    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: AppColors.inputDarkColor,
      hintStyle: const TextStyle(
        color: AppColors.secTextDarkColor,
        fontSize: 14,
      ),
      prefixIconColor: AppColors.mutedIconDarkColor,
      suffixIconColor: AppColors.mutedIconDarkColor,
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(color: AppColors.borderDarkColor),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(color: AppColors.borderDarkColor),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(color: AppColors.primaryDarkColor, width: 1.4),
      ),
    ),
    dividerTheme: const DividerThemeData(
      color: AppColors.borderDarkColor,
      thickness: 1,
    ),
    textTheme: _buildTextTheme(
      mainColor: AppColors.mainTextDarkColor,
      secColor: AppColors.secTextDarkColor,
    ),
  );

  static TextTheme _buildTextTheme({
    required Color mainColor,
    required Color secColor,
  }) {
    return TextTheme(
      headlineLarge: TextStyle(
        color: mainColor,
        fontSize: 28,
        fontWeight: FontWeight.w700,
      ),
      headlineMedium: TextStyle(
        color: mainColor,
        fontSize: 24,
        fontWeight: FontWeight.w600,
      ),
      titleLarge: TextStyle(
        color: mainColor,
        fontSize: 20,
        fontWeight: FontWeight.w600,
      ),
      titleMedium: TextStyle(
        color: mainColor,
        fontSize: 16,
        fontWeight: FontWeight.w600,
      ),
      titleSmall: TextStyle(
        color: mainColor,
        fontSize: 14,
        fontWeight: FontWeight.w600,
      ),
      bodyLarge: TextStyle(
        color: mainColor,
        fontSize: 16,
        fontWeight: FontWeight.w400,
      ),
      bodyMedium: TextStyle(
        color: secColor,
        fontSize: 14,
        fontWeight: FontWeight.w400,
      ),
      bodySmall: TextStyle(
        color: secColor,
        fontSize: 12,
        fontWeight: FontWeight.w400,
      ),
      labelLarge: TextStyle(
        color: mainColor,
        fontSize: 14,
        fontWeight: FontWeight.w500,
      ),
      labelMedium: TextStyle(
        color: secColor,
        fontSize: 12,
        fontWeight: FontWeight.w500,
      ),
      labelSmall: TextStyle(
        color: secColor,
        fontSize: 11,
        fontWeight: FontWeight.w400,
      ),
    );
  }
}