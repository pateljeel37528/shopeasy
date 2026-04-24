import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AppTheme {
  // Amazon Color Palette
  static const Color amazonTeal = Color(0xFF84D8E3);
  static const Color amazonTealGradient = Color(0xFFA6E6CE);
  static const Color amazonYellow = Color(0xFFF0C14B);
  static const Color amazonYellowBorder = Color(0xFFA88734);
  static const Color amazonOrange = Color(0xFFFFA41C);
  static const Color amazonDark = Color(0xFF232F3E);
  static const Color amazonDarker = Color(0xFF131A22);
  static const Color amazonBlueLink = Color(0xFF007185);
  static const Color amazonGreen = Color(0xFF067D62);
  static const Color amazonRed = Color(0xFFB12704);
  static const Color amazonBg = Color(0xFFEAEDED);
  static const Color amazonLightBg = Color(0xFFF5F5F5);
  static const Color primeBlue = Color(0xFF1A98FF);

  static final LinearGradient appBarGradient = const LinearGradient(
    colors: [amazonTeal, amazonTealGradient],
    begin: Alignment.centerLeft,
    end: Alignment.centerRight,
  );

  static ThemeData get lightTheme {
    return ThemeData(
      useMaterial3: true,
      textTheme: GoogleFonts.interTextTheme(),
      colorScheme: ColorScheme.fromSeed(
        seedColor: amazonTeal,
        primary: amazonTeal,
        secondary: amazonYellow,
        surface: Colors.white,
      ),
      appBarTheme: AppBarTheme(
        backgroundColor: amazonTeal,
        elevation: 0,
        iconTheme: const IconThemeData(color: Colors.black87),
        titleTextStyle: GoogleFonts.inter(
          color: Colors.black87,
          fontSize: 18,
          fontWeight: FontWeight.w500,
        ),
      ),
      scaffoldBackgroundColor: amazonBg,
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: amazonYellow,
          foregroundColor: Colors.black87,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(8),
            side: const BorderSide(color: amazonYellowBorder, width: 1),
          ),
          padding: const EdgeInsets.symmetric(vertical: 14),
          elevation: 0,
          textStyle: GoogleFonts.inter(
            fontSize: 14,
            fontWeight: FontWeight.w500,
          ),
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(4),
          borderSide: const BorderSide(color: Color(0xFFCCCCCC)),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(4),
          borderSide: const BorderSide(color: amazonOrange, width: 2),
        ),
        contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
        filled: true,
        fillColor: Colors.white,
      ),
      dividerTheme: const DividerThemeData(
        color: Color(0xFFE7E7E7),
        thickness: 1,
        space: 0,
      ),
    );
  }
}
