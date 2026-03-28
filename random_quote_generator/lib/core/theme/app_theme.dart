import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AppTheme {
  static const Color primaryDark = Color(0xFF1A1A1D);
  static const Color accentColor = Color(0xFFC3073F);
  static const Color glassWhite = Colors.white10;

  static ThemeData get zenDark {
    return ThemeData.dark().copyWith(
      scaffoldBackgroundColor: primaryDark,
      primaryColor: accentColor,
      colorScheme: const ColorScheme.dark().copyWith(
        primary: accentColor,
        secondary: accentColor,
      ),
      textTheme: GoogleFonts.montserratTextTheme(ThemeData.dark().textTheme),
    );
  }

  static TextStyle get quoteStyle => GoogleFonts.playfairDisplay(
        fontSize: 32,
        fontWeight: FontWeight.bold,
        color: Colors.white,
        fontStyle: FontStyle.italic,
      );

  static TextStyle get authorStyle => GoogleFonts.montserrat(
        fontSize: 18,
        fontWeight: FontWeight.w300,
        color: Colors.white70,
        letterSpacing: 1.2,
      );
}
