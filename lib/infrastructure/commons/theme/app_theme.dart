import 'package:flutter/material.dart';

class AppTheme {
  static ThemeData get light {
    const primary = Color.fromARGB(255, 191, 189, 237);

    return ThemeData(
      useMaterial3: true,
      scaffoldBackgroundColor: const Color.fromARGB(255, 4, 4, 11),
      colorScheme: ColorScheme.fromSeed(seedColor: primary, primary: primary),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: Colors.white,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: BorderSide.none,
        ),
      ),
    );
  }
}
