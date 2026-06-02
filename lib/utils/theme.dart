import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AppTheme {
  // === Emerald Palette ===
  static const Color emerald        = Color(0xFF059669);
  static const Color emeraldLight   = Color(0xFF34D399);
  static const Color emeraldDark    = Color(0xFF065F46);
  static const Color emeraldSurface = Color(0xFFECFDF5);
  static const Color emeraldMid     = Color(0xFFD1FAE5);
  static const Color teal           = Color(0xFF0D9488);
  static const Color mint           = Color(0xFF6EE7B7);

  // Category colours
  static const Map<String, Color> catColors = {
    'Makro':       Color(0xFF059669),
    'Mikro':       Color(0xFF0D9488),
    'Pasar Modal': Color(0xFF0891B2),
    'Moneter':     Color(0xFF7C3AED),
    'Perdagangan': Color(0xFFD97706),
  };
  static const Map<String, Color> catSoftColors = {
    'Makro':       Color(0xFFD1FAE5),
    'Mikro':       Color(0xFFCCFBF1),
    'Pasar Modal': Color(0xFFCFFAFE),
    'Moneter':     Color(0xFFEDE9FE),
    'Perdagangan': Color(0xFFFEF3C7),
  };

  static Color catColor(String c) => catColors[c] ?? emerald;
  static Color catSoft(String c)  => catSoftColors[c] ?? emeraldSurface;

  // === LIGHT ===
  static ThemeData light() {
    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.light,
      colorScheme: ColorScheme.fromSeed(seedColor: emerald, brightness: Brightness.light)
          .copyWith(primary: emerald, surface: const Color(0xFFF0FDF4)),
      scaffoldBackgroundColor: const Color(0xFFF0FDF4),
      cardColor: Colors.white,
      textTheme: _textTheme(false),
      appBarTheme: AppBarTheme(
        backgroundColor: Colors.white,
        foregroundColor: const Color(0xFF064E3B),
        elevation: 0,
        surfaceTintColor: Colors.transparent,
        titleTextStyle: GoogleFonts.spaceGrotesk(
          fontSize: 20, fontWeight: FontWeight.w700, color: const Color(0xFF064E3B),
        ),
      ),
      inputDecorationTheme: _inputDeco(false),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: emerald,
          foregroundColor: Colors.white,
          elevation: 0,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
          textStyle: GoogleFonts.spaceGrotesk(fontWeight: FontWeight.w600, fontSize: 15),
        ),
      ),
    );
  }

  // === DARK ===
  static ThemeData dark() {
    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.dark,
      colorScheme: ColorScheme.fromSeed(seedColor: emerald, brightness: Brightness.dark)
          .copyWith(primary: emeraldLight, surface: const Color(0xFF0A1A12)),
      scaffoldBackgroundColor: const Color(0xFF0A1A12),
      cardColor: const Color(0xFF112318),
      textTheme: _textTheme(true),
      appBarTheme: AppBarTheme(
        backgroundColor: const Color(0xFF0D1F15),
        foregroundColor: const Color(0xFFD1FAE5),
        elevation: 0,
        surfaceTintColor: Colors.transparent,
        titleTextStyle: GoogleFonts.spaceGrotesk(
          fontSize: 20, fontWeight: FontWeight.w700, color: const Color(0xFFD1FAE5),
        ),
      ),
      inputDecorationTheme: _inputDeco(true),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: emeraldLight,
          foregroundColor: const Color(0xFF064E3B),
          elevation: 0,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
          textStyle: GoogleFonts.spaceGrotesk(fontWeight: FontWeight.w600, fontSize: 15),
        ),
      ),
    );
  }

  static TextTheme _textTheme(bool dark) {
    final h = dark ? const Color(0xFFD1FAE5) : const Color(0xFF064E3B);
    final b = dark ? const Color(0xFFA7F3D0) : const Color(0xFF065F46);
    final s = dark ? const Color(0xFF6EE7B7) : const Color(0xFF047857);
    return TextTheme(
      displayLarge:  GoogleFonts.spaceGrotesk(fontSize: 32, fontWeight: FontWeight.w800, color: h),
      displayMedium: GoogleFonts.spaceGrotesk(fontSize: 26, fontWeight: FontWeight.w700, color: h),
      headlineLarge: GoogleFonts.spaceGrotesk(fontSize: 22, fontWeight: FontWeight.w700, color: h),
      headlineMedium:GoogleFonts.spaceGrotesk(fontSize: 18, fontWeight: FontWeight.w600, color: h),
      headlineSmall: GoogleFonts.spaceGrotesk(fontSize: 15, fontWeight: FontWeight.w600, color: h),
      titleLarge:    GoogleFonts.spaceGrotesk(fontSize: 16, fontWeight: FontWeight.w700, color: h),
      titleMedium:   GoogleFonts.spaceGrotesk(fontSize: 14, fontWeight: FontWeight.w600, color: h),
      bodyLarge:     GoogleFonts.inter(fontSize: 15, fontWeight: FontWeight.w400, color: b, height: 1.7),
      bodyMedium:    GoogleFonts.inter(fontSize: 13, fontWeight: FontWeight.w400, color: s, height: 1.6),
      bodySmall:     GoogleFonts.inter(fontSize: 12, fontWeight: FontWeight.w400, color: s),
      labelLarge:    GoogleFonts.spaceGrotesk(fontSize: 13, fontWeight: FontWeight.w600, color: h),
      labelMedium:   GoogleFonts.spaceGrotesk(fontSize: 11, fontWeight: FontWeight.w600, color: s, letterSpacing: 0.05),
    );
  }

  static InputDecorationTheme _inputDeco(bool dark) {
    final fill = dark ? const Color(0xFF112318) : const Color(0xFFECFDF5);
    final border = dark ? const Color(0xFF1A3D28) : const Color(0xFFBBF7D0);
    return InputDecorationTheme(
      filled: true,
      fillColor: fill,
      border: OutlineInputBorder(borderRadius: BorderRadius.circular(14), borderSide: BorderSide(color: border)),
      enabledBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(14), borderSide: BorderSide(color: border)),
      focusedBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(14), borderSide: const BorderSide(color: emerald, width: 1.5)),
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
    );
  }
}
