import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AppTheme {
  static const primary = Color(0xFFD4FF00); // Neon Lime
  static const bg = Color(0xFF000000); // True Black for OLED
  static const surface = Color(0xFF1C1C1E); // Apple-style dark gray
  static const accentBlue = Color(0xFF007AFF);
  static const accentOrange = Color(0xFFFF9500);

  static ThemeData get dark => ThemeData(
    useMaterial3: true,
    brightness: Brightness.dark,
    scaffoldBackgroundColor: bg,
    colorScheme: const ColorScheme.dark(
      primary: primary,
      surface: surface,
      onSurface: Colors.white,
    ),
    cardTheme: CardThemeData(
      color: surface,
      elevation: 0,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(28)),
    ),
    textTheme: GoogleFonts.outfitTextTheme(ThemeData.dark().textTheme).copyWith(
      headlineLarge: GoogleFonts.outfit(fontWeight: FontWeight.w800, color: Colors.white),
      titleMedium: GoogleFonts.outfit(fontWeight: FontWeight.w600, color: Colors.white70),
    ),
  );
}
