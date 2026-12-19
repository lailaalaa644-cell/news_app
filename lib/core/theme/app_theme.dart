import 'package:google_fonts/google_fonts.dart';
import 'package:material_ui/material_ui.dart';
import 'package:news_app/core/theme/app_colors.dart';

abstract class AppTheme {
  static ThemeData? lightTheme = ThemeData(
    appBarTheme: AppBarTheme(backgroundColor: Colors.transparent,),
    scaffoldBackgroundColor: AppColors.scaffoldColor,
    textTheme: TextTheme(
      headlineSmall: GoogleFonts.inter(
        color: AppColors.black,
        fontSize: 24,
        fontWeight: FontWeight.w700,
        height: 1.5,
        letterSpacing: -0.528,
      ),
      titleLarge: GoogleFonts.inter(
        fontSize: 20,
        fontWeight: FontWeight.w500,
        height: 1.5,
        letterSpacing: -0.44,
      ),
    ),
  );

  static ThemeData darkTheme = ThemeData(
    appBarTheme: AppBarTheme(
      backgroundColor: AppColors.scaffoldDarkColor,
    ),
    scaffoldBackgroundColor: AppColors.scaffoldDarkColor,
    textTheme: TextTheme(
      headlineSmall: GoogleFonts.inter(
        color: AppColors.black,
        fontSize: 24,
        fontWeight: FontWeight.w700,
        height: 1.5,
        letterSpacing: -0.528,
      ),
      titleLarge: GoogleFonts.inter(
        fontSize: 20,
        fontWeight: FontWeight.w500,
        height: 1.5,
        letterSpacing: -0.44,
      ),
    ),
  );
}
