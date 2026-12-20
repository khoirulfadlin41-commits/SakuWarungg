import 'package:flutter/material.dart';

class AppColors {
  AppColors._();

  static const Color hijau = Color(0xFF53854C);
  static const Color muda = Color(0xFFE3EBD8);
  static const Color krem = Color(0xFFFAF7F0);
}

class AppTheme {
  AppTheme._();

  static ThemeData get light => ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: AppColors.hijau),
        scaffoldBackgroundColor: AppColors.krem,
        appBarTheme: const AppBarTheme(
          backgroundColor: AppColors.krem,
          foregroundColor: AppColors.hijau,
          surfaceTintColor: Colors.transparent,
        ),
        inputDecorationTheme: InputDecorationTheme(
          border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
          isDense: true,
        ),
        filledButtonTheme: FilledButtonThemeData(
          style: FilledButton.styleFrom(
            backgroundColor: AppColors.hijau,
            foregroundColor: Colors.white,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
            minimumSize: const Size(0, 46),
          ),
        ),
      );
}
