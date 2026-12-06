import 'package:flutter/material.dart';

class AppColors {
  static const primary = Color(0xFFE50914);
  static const primarySoft = Color(0xFFFF3B30);
  static const bgDark = Color(0xFF0B0B0F);
  static const cardDark = Color(0xFF17171C);
  static const fieldDark = Color(0xFF1E1E24);
  static const bgLight = Color(0xFFF7F7F9);
  static const inkLight = Color(0xFF141414);
  static const List<Color> gradient = [Color(0xFFFF512F), Color(0xFFE50914)];
}

class AppTheme {
  static ThemeData get light => _base(Brightness.light);
  static ThemeData get dark => _base(Brightness.dark);

  static ThemeData _base(Brightness b) {
    final isLight = b == Brightness.light;
    final scheme = ColorScheme.fromSeed(seedColor: AppColors.primary, brightness: b);
    return ThemeData(
      useMaterial3: true,
      colorScheme: scheme.copyWith(primary: AppColors.primary, secondary: AppColors.primarySoft),
      scaffoldBackgroundColor: isLight ? AppColors.bgLight : AppColors.bgDark,
      appBarTheme: AppBarTheme(
        centerTitle: false,
        elevation: 0,
        backgroundColor: Colors.transparent,
        foregroundColor: isLight ? AppColors.inkLight : Colors.white,
        titleTextStyle: TextStyle(
            fontSize: 22,
            fontWeight: FontWeight.w900,
            letterSpacing: .5,
            color: isLight ? AppColors.inkLight : Colors.white),
      ),
      cardTheme: CardThemeData(
        color: isLight ? Colors.white : AppColors.cardDark,
        elevation: 0,
        margin: EdgeInsets.zero,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: isLight ? Colors.white : AppColors.fieldDark,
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
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(26)),
          textStyle: const TextStyle(fontWeight: FontWeight.w800, letterSpacing: .3),
        ),
      ),
      chipTheme: ChipThemeData(
        selectedColor: AppColors.primary,
        backgroundColor: isLight ? Colors.white : AppColors.fieldDark,
        side: BorderSide(color: isLight ? Colors.black12 : Colors.white24),
        shape: const StadiumBorder(),
        labelStyle: TextStyle(
            fontSize: 12,
            fontWeight: FontWeight.w600,
            color: isLight ? AppColors.inkLight : Colors.white),
        secondaryLabelStyle: const TextStyle(fontSize: 12, fontWeight: FontWeight.w700, color: Colors.white),
      ),
      dividerTheme: DividerThemeData(color: isLight ? Colors.black12 : Colors.white12),
      snackBarTheme: SnackBarThemeData(
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      ),
    );
  }

  static OutlineInputBorder _border(bool isLight, {bool focused = false}) => OutlineInputBorder(
        borderRadius: BorderRadius.circular(16),
        borderSide: BorderSide(
          color: focused ? AppColors.primary : (isLight ? Colors.black12 : Colors.white24),
          width: focused ? 2 : 1,
        ),
      );
}
