import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AppTheme {
  static const primaryColor = Color(0xFF1A1A1A);
  static const accentColor = Color(0xFFE07A5F);
  static const surfaceColor = Color(0xFF2D2D2D);
  static const textColor = Color(0xFFF4F1DE);

  static ThemeData get darkTheme {
    return ThemeData(
      useMaterial3: true,
      scaffoldBackgroundColor: primaryColor,
      colorScheme: ColorScheme.dark(
        primary: accentColor,
        surface: surfaceColor,
        background: primaryColor,
      ),
      textTheme: TextTheme(
        headlineMedium: GoogleFonts.playfairDisplay(
          color: textColor,
          fontSize: 24,
          fontWeight: FontWeight.bold,
        ),
        bodyLarge: GoogleFonts.lato(
          color: textColor,
          fontSize: 18,
          height: 1.5,
        ),
        labelMedium: GoogleFonts.lato(
          color: Colors.grey[400],
          fontSize: 14,
        ),
      ),
      appBarTheme: AppBarTheme(
        backgroundColor: primaryColor,
        elevation: 0,
        titleTextStyle: GoogleFonts.playfairDisplay(
          color: textColor,
          fontSize: 22,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }
}