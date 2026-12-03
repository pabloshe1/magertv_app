import 'package:flutter/material.dart';

class AppColors {
  static const primary = Color(0xFF6C5CE7);
  static const primaryDark = Color(0xFF4834D4);
  static const accent = Color(0xFFFF6B81);
  static const bgLight = Color(0xFFF6F5FB);
  static const bgDark = Color(0xFF121220);
  static const cardDark = Color(0xFF1E1E32);
  static const List<Color> gradient = [primary, primaryDark];
}

class AppTheme {
  static ThemeData get light => _base(Brightness.light);
  static ThemeData get dark => _base(Brightness.dark);

  static ThemeData _base(Brightness b) {
    final isLight = b == Brightness.light;
    return ThemeData(
      useMaterial3: true,
      colorScheme: ColorScheme.fromSeed(
          seedColor: AppColors.primary, brightness: b, secondary: AppColors.accent),
      scaffoldBackgroundColor: isLight ? AppColors.bgLight : AppColors.bgDark,
      appBarTheme: AppBarTheme(
        centerTitle: false,
        elevation: 0,
        backgroundColor: Colors.transparent,
        foregroundColor: isLight ? const Color(0xFF1B1B2F) : Colors.white,
        titleTextStyle: TextStyle(
            fontSize: 22,
            fontWeight: FontWeight.w800,
            letterSpacing: .3,
            color: isLight ? const Color(0xFF1B1B2F) : Colors.white),
      ),
      cardTheme: CardThemeData(
        color: isLight ? Colors.white : AppColors.cardDark,
        elevation: 0,
        margin: EdgeInsets.zero,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: isLight ? Colors.white : AppColors.cardDark,
        border: _border(isLight),
        enabledBorder: _border(isLight),
        focusedBorder: _border(isLight, focused: true),
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColors.primary,
          foregroundColor: Colors.white,
          minimumSize: const Size.fromHeight(52),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
          textStyle: const TextStyle(fontWeight: FontWeight.w700),
        ),
      ),
      snackBarTheme: SnackBarThemeData(
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      ),
    );
  }

  static OutlineInputBorder _border(bool isLight, {bool focused = false}) =>
      OutlineInputBorder(
        borderRadius: BorderRadius.circular(16),
        borderSide: BorderSide(
          color: focused
              ? AppColors.primary
              : (isLight ? const Color(0x1A1B1B2F) : Colors.white24),
          width: focused ? 2 : 1,
        ),
      );
}
