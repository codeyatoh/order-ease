import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AppTheme {
  // Colors
  static const Color primary = Color(0xFF8B4513);
  static const Color secondary = Color(0xFFFF6B35);
  static const Color accent = Color(0xFF4CAF50);
  static const Color background = Color(0xFFFFFBF5);
  static const Color surface = Color(0xFFF8F4F0);
  static const Color textColor = Color(0xFF2D2D2D);

  // Font Family Names
  static const String poppins = 'Poppins';
  static const String pacifico = 'Pacifico';

  static ThemeData get theme {
    return ThemeData(
      primaryColor: primary,
      scaffoldBackgroundColor: background,
      fontFamily: GoogleFonts.poppins().fontFamily,
      colorScheme: const ColorScheme.light(
        primary: primary,
        secondary: secondary,
        surface: surface,
        background: background,
      ),
      textTheme: TextTheme(
        displayLarge: GoogleFonts.poppins(
          fontWeight: FontWeight.w700,
          color: textColor,
        ),
        displayMedium: GoogleFonts.poppins(
          fontWeight: FontWeight.w600,
          color: textColor,
        ),
        displaySmall: GoogleFonts.poppins(
          fontWeight: FontWeight.w500,
          color: textColor,
        ),
        bodyLarge: GoogleFonts.poppins(
          fontWeight: FontWeight.w400,
          color: textColor,
        ),
        bodyMedium: GoogleFonts.poppins(
          fontWeight: FontWeight.w400,
          color: textColor,
        ),
        bodySmall: GoogleFonts.poppins(
          fontWeight: FontWeight.w300,
          color: textColor,
        ),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: primary,
          foregroundColor: Colors.white,
          textStyle: GoogleFonts.poppins(fontWeight: FontWeight.w600),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
        ),
      ),
    );
  }
}
