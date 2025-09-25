import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AppTheme {
  static const _primary = Color(0xFF5B86E5);
  static const _secondary = Color(0xFF36D1DC);
  static const _bgLight = Color(0xFFF7F9FC);
  static const _bgDark = Color(0xFF0B1220);

  static ThemeData get light {
    final base = ThemeData.light(useMaterial3: true);
    final scheme = ColorScheme.fromSeed(seedColor: _primary).copyWith(
      secondary: _secondary,
    );

    return base.copyWith(
      colorScheme: scheme,
      scaffoldBackgroundColor: _bgLight,
      textTheme: GoogleFonts.interTextTheme(base.textTheme),
      appBarTheme: const AppBarTheme(centerTitle: false, elevation: 0),
      // ⬇⬇ AQUÍ: CardThemeData (no CardTheme)
      cardTheme: CardThemeData(
        elevation: 1,
        color: Colors.white,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: Colors.white,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: BorderSide.none,
        ),
      ),
      floatingActionButtonTheme: const FloatingActionButtonThemeData(
        elevation: 2,
      ),
    );
  }

  static ThemeData get dark {
    final base = ThemeData.dark(useMaterial3: true);
    final scheme = ColorScheme.fromSeed(
      seedColor: _primary,
      brightness: Brightness.dark,
    ).copyWith(
      secondary: _secondary,
    );

    return base.copyWith(
      colorScheme: scheme,
      scaffoldBackgroundColor: _bgDark,
      textTheme: GoogleFonts.interTextTheme(base.textTheme),
      // ⬇⬇ AQUÍ: CardThemeData (no CardTheme)
      cardTheme: CardThemeData(
        elevation: 1,
        color: const Color(0xFF121A2A),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: const Color(0xFF121A2A),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: BorderSide.none,
        ),
      ),
    );
  }
}
