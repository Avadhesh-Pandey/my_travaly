import 'package:flutter/material.dart';

class AppTheme {
  static ThemeData lightTheme = ThemeData(
    useMaterial3: true,
    primaryColor: Color(0xFF007BFF),
    scaffoldBackgroundColor: Colors.white,

    colorScheme: ColorScheme.light(
      primary: Color(0xFF007BFF),
      secondary: Color(0xFFFFC107),
      surface: Colors.white,
      onPrimary: Colors.white,
      onSurface: Colors.black87,
    ),
    fontFamily: 'Inter',
    textTheme: const TextTheme(
      titleLarge: TextStyle(
        fontSize: 18,
        fontWeight: FontWeight.w600,
        color: Colors.black87,
      ),
      titleMedium: TextStyle(
        fontSize: 16,
        fontWeight: FontWeight.w600,
        color: Colors.black87,
      ),
      bodyMedium: TextStyle(
        fontSize: 14,
        fontWeight: FontWeight.w500,
        color: Colors.black54,
      ),
      labelSmall: TextStyle(
        fontSize: 12,
        fontWeight: FontWeight.w400,
        color: Colors.black54,
      ),
    ),
    // elevatedButtonTheme: ElevatedButtonThemeData(
    //   style: ElevatedButton.styleFrom(
    //     backgroundColor: Color(0xFF007BFF),
    //     foregroundColor: Colors.white,
    //     shape: RoundedRectangleBorder(
    //       borderRadius: BorderRadius.circular(32),
    //     ),
    //     padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 10),
    //     elevation: 1,
    //     textStyle: const TextStyle(
    //       fontSize: 14,
    //       fontWeight: FontWeight.w600,
    //     ),
    //   ),
    // ),
    iconTheme: const IconThemeData(
      color: Colors.black54,
      size: 18,
    ),
    // Rating star color
    snackBarTheme: const SnackBarThemeData(
      backgroundColor: Color(0xFF007BFF),
      contentTextStyle: TextStyle(color: Colors.white),
    ),
  );
}
