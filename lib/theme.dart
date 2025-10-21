import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AppTheme {
  // Define colors based on the original code
  static const Color primaryBackground = Color(0xFFEBEAF3);
  static const Color secondaryBackground = Color(0xFFFFFFFF);
  static const Color primaryColor = Color(0xFFF97316);
  static const Color primaryText = Color(0xFF14181B);
  static const Color secondaryText = Color(0xFF57636C);
  static const Color alternate = Color(0xFFE0E3E7);
  static const Color error = Color(0xFFFF5963);

  static TextStyle headlineLarge(BuildContext context) {
    return GoogleFonts.interTight(
      fontWeight: FontWeight.bold,
      fontSize: 32,
      color: const Color(0xFF0C3C78),
    );
  }

  static TextStyle bodyMedium(BuildContext context) {
    return GoogleFonts.inter(
      fontWeight: FontWeight.w600,
      fontSize: 14,
      color: const Color(0xFF555B6E),
    );
  }

  static TextStyle titleSmall(BuildContext context) {
    return GoogleFonts.interTight(
      fontWeight: FontWeight.w500,
      fontSize: 16,
      color: Colors.white,
    );
  }
}