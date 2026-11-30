
import 'package:flutter/material.dart';

class AppTheme {
  static final ThemeData light = ThemeData(
    useMaterial3: true,
    brightness: Brightness.light,

    colorScheme: ColorScheme.fromSeed(
      seedColor: const Color(0xFF5268D9),
      brightness: Brightness.light,
    ).copyWith(
      surface: const Color(0xFFF6F8FC),
      onSurface: const Color(0xFF202B45),
      primary: const Color(0xFF5268D9),
      outline: const Color(0xFFD9E0EF),
    ),

    scaffoldBackgroundColor: const Color(0xFFF6F8FC),

    appBarTheme: const AppBarTheme(
      backgroundColor: Color(0xFFF6F8FC),
      foregroundColor: Color(0xFF202B45),
      elevation: 0,
    ),
  );

  static final ThemeData dark = ThemeData(
    useMaterial3: true,
    brightness: Brightness.dark,

    colorScheme: ColorScheme.fromSeed(
      seedColor: const Color(0xFF5268D9),
      brightness: Brightness.dark,
    ).copyWith(
      surface: const Color(0xFF252B38),
      onSurface: const Color(0xFFF6F8FC),
      primary: const Color(0xFF8EA2FF),
      outline: const Color(0xFF4B5568),
    ),

    scaffoldBackgroundColor: const Color(0xFF252B38),

    appBarTheme: const AppBarTheme(
      backgroundColor: Color(0xFF252B38),
      foregroundColor: Color(0xFFF6F8FC),
      elevation: 0,
    ),
  );
}
