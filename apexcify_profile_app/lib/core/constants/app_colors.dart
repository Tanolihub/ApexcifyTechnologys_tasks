import 'package:flutter/material.dart';

class AppColors {
  // Apexcify Official Palette
  static const Color navy = Color(0xFF001F3F);
  static const Color electricBlue = Color(0xFF007BFF);
  static const Color cyan = Color(0xFF00D4FF);
  
  // Backgrounds & Neutrals
  static const Color background = Color(0xFFF8F9FA);
  static const Color white = Colors.white;
  static const Color cardShadow = Color(0x1A000000);
  
  // Text Colors
  static const Color textPrimary = Color(0xFF1A1A1A);
  static const Color textSecondary = Color(0xFF757575);
  
  // Gradients
  static const LinearGradient headerGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [navy, electricBlue],
  );

  static const LinearGradient fabGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [electricBlue, cyan],
  );
}
