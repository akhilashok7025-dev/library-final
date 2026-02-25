import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AppTheme {
  static const Color primaryColor = Color(0xFF6A11CB);
  static const Color secondaryColor = Color(0xFF2575FC);
  static const Color accentColor = Color(0xFF00D2FF);

  // Poppins text theme applied globally
  static final TextTheme _poppinsTextTheme = GoogleFonts.poppinsTextTheme(
    const TextTheme(
      displayLarge:  TextStyle(fontWeight: FontWeight.bold,   color: Colors.black87),
      displayMedium: TextStyle(fontWeight: FontWeight.bold,   color: Colors.black87),
      headlineLarge: TextStyle(fontWeight: FontWeight.w700,   color: Colors.black87),
      headlineMedium:TextStyle(fontWeight: FontWeight.w600,   color: Colors.black87),
      titleLarge:    TextStyle(fontWeight: FontWeight.w600,   color: Colors.black87),
      titleMedium:   TextStyle(fontWeight: FontWeight.w500,   color: Colors.black87),
      bodyLarge:     TextStyle(                               color: Colors.black87),
      bodyMedium:    TextStyle(                               color: Colors.black54),
      bodySmall:     TextStyle(                               color: Colors.black45),
      labelLarge:    TextStyle(fontWeight: FontWeight.w600,   letterSpacing: 0.3),
    ),
  );

  static final ThemeData lightTheme = ThemeData(
    useMaterial3: true,
    primaryColor: primaryColor,
    scaffoldBackgroundColor: const Color(0xFFF5F7FA),
    colorScheme: ColorScheme.fromSwatch().copyWith(
      primary: primaryColor,
      secondary: secondaryColor,
      surface: Colors.white,
    ),

    // ── Global Poppins font ─────────────────────────────
    textTheme: _poppinsTextTheme,
    primaryTextTheme: _poppinsTextTheme,

    // ── AppBar ───────────────────────────────────────────
    appBarTheme: AppBarTheme(
      backgroundColor: Colors.transparent,
      elevation: 0,
      centerTitle: false,
      iconTheme: const IconThemeData(color: Colors.black87),
      titleTextStyle: GoogleFonts.poppins(
        color: Colors.black87,
        fontSize: 22,
        fontWeight: FontWeight.w700,
        letterSpacing: 0.2,
      ),
    ),

    // ── Elevated Button ──────────────────────────────────
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: primaryColor,
        foregroundColor: Colors.white,
        elevation: 4,
        shadowColor: primaryColor.withOpacity(0.4),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
        textStyle: GoogleFonts.poppins(
          fontSize: 15,
          fontWeight: FontWeight.w600,
          letterSpacing: 0.4,
        ),
      ),
    ),

    // ── Input Decoration ─────────────────────────────────
    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: Colors.white,
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(16),
        borderSide: BorderSide.none,
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(16),
        borderSide: BorderSide(color: Colors.grey.shade200),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(16),
        borderSide: const BorderSide(color: primaryColor, width: 2),
      ),
      contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 18),
      prefixIconColor: Colors.grey.shade400,
      labelStyle: GoogleFonts.poppins(color: Colors.grey.shade600, fontSize: 14),
      hintStyle: GoogleFonts.poppins(color: Colors.grey.shade400, fontSize: 14),
    ),

    // ── Card ─────────────────────────────────────────────
    cardTheme: CardThemeData(
      color: Colors.white,
      elevation: 2,
      shadowColor: Colors.black.withOpacity(0.05),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      margin: EdgeInsets.zero,
    ),

    // ── FAB ──────────────────────────────────────────────
    floatingActionButtonTheme: FloatingActionButtonThemeData(
      backgroundColor: secondaryColor,
      foregroundColor: Colors.white,
      elevation: 8,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
    ),
  );
}
