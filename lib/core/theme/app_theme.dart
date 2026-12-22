import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AppTheme {
  static const Color bgDark = Color(0xFF05140F);
  static const Color surfaceDark = Color(0xFF0D271E);
  static const Color surface2Dark = Color(0xFF133629);
  static const Color gold = Color(0xFFD9B66F);
  static const Color goldBright = Color(0xFFF2DC9F);
  static const Color textDark = Color(0xFFF8F3E7);
  static const Color mutedDark = Color(0xFFA4B6AA);

  static const Color bgLight = Color(0xFFF4EFE3);
  static const Color surfaceLight = Color(0xFFFFFCF4);
  static const Color textLight = Color(0xFF133126);
  static const Color mutedLight = Color(0xFF4F665B);

  static ThemeData darkTheme() {
    final base = ThemeData.dark(useMaterial3: true);
    return base.copyWith(
      scaffoldBackgroundColor: bgDark,
      colorScheme: const ColorScheme.dark(
        primary: gold,
        secondary: Color(0xFF2C8060),
        surface: surfaceDark,
        onPrimary: Color(0xFF14231A),
        onSurface: textDark,
      ),
      textTheme: GoogleFonts.tajawalTextTheme(base.textTheme).apply(
        bodyColor: textDark,
        displayColor: goldBright,
      ),
      cardTheme: CardThemeData(
        color: surfaceDark,
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
          side: BorderSide(color: gold.withOpacity(0.24)),
        ),
      ),
      appBarTheme: const AppBarTheme(
        backgroundColor: Color(0xFF071D18),
        foregroundColor: gold,
        elevation: 0,
        centerTitle: false,
      ),
      navigationBarTheme: NavigationBarThemeData(
        backgroundColor: const Color(0xFF071D18),
        indicatorColor: gold.withOpacity(0.18),
        labelTextStyle: WidgetStateProperty.all(
          const TextStyle(fontSize: 12, fontWeight: FontWeight.w600),
        ),
      ),
    );
  }

  static ThemeData lightTheme() {
    final base = ThemeData.light(useMaterial3: true);
    return base.copyWith(
      scaffoldBackgroundColor: bgLight,
      colorScheme: const ColorScheme.light(
        primary: Color(0xFF9A732A),
        secondary: Color(0xFF1D694B),
        surface: surfaceLight,
        onPrimary: Colors.white,
        onSurface: textLight,
      ),
      textTheme: GoogleFonts.tajawalTextTheme(base.textTheme).apply(
        bodyColor: textLight,
        displayColor: const Color(0xFF7B591D),
      ),
      cardTheme: CardThemeData(
        color: surfaceLight,
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
          side: const BorderSide(color: Color(0x449A732A)),
        ),
      ),
      appBarTheme: const AppBarTheme(
        backgroundColor: Color(0xFFFBF7EC),
        foregroundColor: Color(0xFF9A732A),
        elevation: 0,
        centerTitle: false,
      ),
    );
  }
}
