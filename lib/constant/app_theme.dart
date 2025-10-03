import 'package:flutter/material.dart';

class AppTheme {
  AppTheme._();

  static const primaryColor = Color(0xFF0D122D);
  static const whiteColor = Colors.white;

  static get themeData => ThemeData(
    colorScheme: ColorScheme.fromSeed(seedColor: primaryColor),
    appBarTheme: AppBarTheme(
      backgroundColor: primaryColor,
      elevation: 0,
      scrolledUnderElevation: 0,
      titleTextStyle: TextStyle(
        color: whiteColor,
        fontSize: 16,
        fontWeight: FontWeight.w600,
      ),
      iconTheme: IconThemeData(color: whiteColor),
      centerTitle: true,
    ),
    textTheme: TextTheme(
      displayLarge: TextStyle(fontSize: 57.0, fontWeight: FontWeight.bold),
      displayMedium: TextStyle(fontSize: 45.0, fontWeight: FontWeight.w600),
      displaySmall: TextStyle(fontSize: 36.0, fontWeight: FontWeight.w500),

      headlineLarge: TextStyle(fontSize: 32.0, fontWeight: FontWeight.bold),
      headlineMedium: TextStyle(fontSize: 28.0, fontWeight: FontWeight.w600),
      headlineSmall: TextStyle(fontSize: 24.0, fontWeight: FontWeight.w500),

      titleLarge: TextStyle(fontSize: 18.0, fontWeight: FontWeight.bold),
      titleMedium: TextStyle(fontSize: 16.0, fontWeight: FontWeight.w600),
      titleSmall: TextStyle(fontSize: 14.0, fontWeight: FontWeight.w500),

      bodyLarge: TextStyle(fontSize: 16.0, fontWeight: FontWeight.w400),
      bodyMedium: TextStyle(fontSize: 14.0, fontWeight: FontWeight.w400),
      bodySmall: TextStyle(fontSize: 12.0, fontWeight: FontWeight.w400),

      labelLarge: TextStyle(fontSize: 14.0, fontWeight: FontWeight.w500),
      labelMedium: TextStyle(fontSize: 12.0, fontWeight: FontWeight.w400),
      labelSmall: TextStyle(fontSize: 11.0, fontWeight: FontWeight.w400),
    ),
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: Colors.white,
        foregroundColor: Colors.black87,
        elevation: 2,
        shadowColor: Colors.blueGrey.withValues(alpha: 0.2),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 24),
      ),
    ),
  );
}
