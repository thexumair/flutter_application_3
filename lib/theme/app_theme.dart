import 'package:flutter/material.dart';

class AppTheme {
  static final ThemeData lightTheme = ThemeData(
    brightness: Brightness.light,
    primarySwatch: Colors.blue,
    scaffoldBackgroundColor: const Color(0xFFF3F4F6), // bg-gray-100
    appBarTheme: const AppBarTheme(
      backgroundColor: Color(0xFF2563EB), // bg-blue-600
      foregroundColor: Colors.white,
      elevation: 4,
    ),
    // Define bubble colors
    colorScheme: ColorScheme.fromSwatch(primarySwatch: Colors.blue).copyWith(
      primary: const Color(0xFF2563EB), // User bubble
      onPrimary: Colors.white, // User text
      secondary: const Color(0xFFE5E7EB), // Bot bubble
      onSecondary: Colors.black87, // Bot text
    ),
  );

  static final ThemeData darkTheme = ThemeData(
    brightness: Brightness.dark,
    primarySwatch: Colors.blue,
    scaffoldBackgroundColor: const Color(0xFF111827), // bg-gray-900
    appBarTheme: const AppBarTheme(
      backgroundColor: Color(0xFF1F2937), // bg-gray-800
      foregroundColor: Colors.white,
      elevation: 4,
    ),
    // Define bubble colors for dark mode
    colorScheme: ColorScheme.fromSwatch(
            primarySwatch: Colors.blue, brightness: Brightness.dark)
        .copyWith(
      primary: const Color(0xFF3B82F6), // User bubble (brighter blue)
      onPrimary: Colors.white, // User text
      secondary: const Color(0xFF374151), // Bot bubble (dark gray)
      onSecondary: Colors.white, // Bot text
    ),
  );
}
