import 'package:material_ui/material_ui.dart';
import 'package:google_fonts/google_fonts.dart';

class AppTheme {
  static const Color primaryColor = Color(0xFFE63946);
  static const Color secondaryColor = Color(0xFF38B6FF);
  static const Color textColor = Color(0xFF1E293B);
  static const Color background = Color(0xFFF5F7FA);
  static const Color cardColor = Colors.white;
  static const Color textLight = Color(0xFF64748B);
  static const Color white = Colors.white;

  static ThemeData get lightTheme {
    return ThemeData(
      useMaterial3: true,

      colorScheme: ColorScheme.fromSeed(
        seedColor: primaryColor,
        primary: primaryColor,
        secondary: secondaryColor,
        surface: background,
        onSurface: textColor,
        onPrimary: white,
        onSecondary: textColor,
        brightness: Brightness.light,
      ),

      scaffoldBackgroundColor: background,

      textTheme: GoogleFonts.montserratTextTheme().apply(
        bodyColor: textColor,
        displayColor: textColor,
      ),

      appBarTheme: AppBarTheme(
        backgroundColor: primaryColor,
        foregroundColor: white,
        elevation: 0,
        centerTitle: true,
        titleTextStyle: GoogleFonts.montserrat(
          color: white,
          fontSize: 20,
          fontWeight: FontWeight.bold,
          letterSpacing: 1.2,
        ),
        iconTheme: const IconThemeData(color: white),
      ),

      cardTheme: CardThemeData(
        color: cardColor,
        elevation: 3,
        shadowColor: secondaryColor.withValues(alpha: 0.3),
        margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(14),
          side: BorderSide(color: secondaryColor.withValues(alpha: 0.4)),
        ),
      ),

      listTileTheme: const ListTileThemeData(
        iconColor: secondaryColor,
        textColor: textColor,
        contentPadding: EdgeInsets.symmetric(horizontal: 16, vertical: 6),
      ),

      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: primaryColor,
          foregroundColor: white,
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(30),
          ),
          textStyle: GoogleFonts.montserrat(
            fontSize: 16,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),

      progressIndicatorTheme: const ProgressIndicatorThemeData(
        color: secondaryColor,
      ),
    );
  }
}