import 'package:flutter/material.dart';

class AppTheme {
  static const Color bgDark = Color(0xFF0B0B12);
  static const Color cardDark = Color(0xFF161622);
  static const Color accent = Color(0xFF7C4DFF);
  static const Color accentSecondary = Color(0xFF00E5FF);

  static ThemeData get darkTheme => ThemeData(
        brightness: Brightness.dark,
        scaffoldBackgroundColor: bgDark,
        primaryColor: accent,
        fontFamily: 'Roboto',
        appBarTheme: const AppBarTheme(
          backgroundColor: Colors.transparent,
          elevation: 0,
          centerTitle: true,
          titleTextStyle: TextStyle(
            fontSize: 22,
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
        textTheme: const TextTheme(
          bodyMedium: TextStyle(color: Colors.white70),
          bodyLarge: TextStyle(color: Colors.white),
        ),
      );

  static LinearGradient get mainGradient => const LinearGradient(
        colors: [Color(0xFF7C4DFF), Color(0xFF00E5FF)],
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
      );
}
