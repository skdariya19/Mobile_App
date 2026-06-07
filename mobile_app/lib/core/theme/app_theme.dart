import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AppTheme {
  // Colors
  static const Color pureBlack = Color(0xFF000000);
  static const Color pureWhite = Color(0xFFFFFFFF);
  static const Color chromeSilver = Color(0xFFD3D3D3);
  static const Color darkChrome = Color(0xFF1E1E1E);
  static const Color bloodRed = Color(0xFF8A0303);

  static final ThemeData darkTheme = ThemeData(
    brightness: Brightness.dark,
    scaffoldBackgroundColor: pureBlack,
    primaryColor: pureBlack,
    cardColor: darkChrome,
    appBarTheme: const AppBarTheme(
      backgroundColor: pureBlack,
      elevation: 0,
    ),
    colorScheme: const ColorScheme.dark(
      primary: pureBlack,
      secondary: bloodRed,
      surface: darkChrome,
      error: bloodRed,
    ),
    textTheme: TextTheme(
      displayLarge: GoogleFonts.cinzel(
        color: chromeSilver,
        fontWeight: FontWeight.bold,
      ),
      displayMedium: GoogleFonts.cinzel(
        color: chromeSilver,
        fontWeight: FontWeight.bold,
      ),
      bodyLarge: GoogleFonts.spaceMono(
        color: chromeSilver,
      ),
      bodyMedium: GoogleFonts.spaceMono(
        color: chromeSilver,
      ),
    ),
  );

  static final ThemeData lightTheme = ThemeData(
    brightness: Brightness.light,
    scaffoldBackgroundColor: pureWhite,
    primaryColor: pureWhite,
    cardColor: const Color(0xFFF0F0F0),
    appBarTheme: const AppBarTheme(
      backgroundColor: pureWhite,
      elevation: 0,
      iconTheme: IconThemeData(color: pureBlack),
    ),
    colorScheme: const ColorScheme.light(
      primary: pureWhite,
      secondary: bloodRed,
      surface: Color(0xFFF0F0F0),
      error: bloodRed,
    ),
    textTheme: TextTheme(
      displayLarge: GoogleFonts.cinzel(
        color: pureBlack,
        fontWeight: FontWeight.bold,
      ),
      displayMedium: GoogleFonts.cinzel(
        color: pureBlack,
        fontWeight: FontWeight.bold,
      ),
      bodyLarge: GoogleFonts.spaceMono(
        color: pureBlack,
      ),
      bodyMedium: GoogleFonts.spaceMono(
        color: pureBlack,
      ),
    ),
  );
}
