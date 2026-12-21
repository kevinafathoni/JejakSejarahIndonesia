import 'package:flutter/material.dart';

class AppColors {
  static const brownDark = Color(0xFF6F4E37);
  static const brown = Color(0xFFA47551);
  static const brownLight = Color(0xFFD7B899);
  static const cream = Color(0xFFF8F1E7);
  static const gold = Color(0xFFC89B5C);
}

class AppTheme {
  static ThemeData get light {
    final scheme = ColorScheme.fromSeed(seedColor: AppColors.brown).copyWith(
      primary: AppColors.brownDark,
      onPrimary: Colors.white,
      secondary: AppColors.brown,
      surface: Colors.white,
      onSurface: const Color(0xFF3B2A1C),
    );
    return _base(scheme, AppColors.cream);
  }

  static ThemeData get dark {
    final scheme = ColorScheme.fromSeed(
      seedColor: AppColors.brown,
      brightness: Brightness.dark,
    ).copyWith(
      primary: AppColors.brownLight,
      onPrimary: const Color(0xFF3B2A1C),
      secondary: AppColors.brown,
      surface: const Color(0xFF2A211B),
      onSurface: const Color(0xFFF2E8DC),
    );
    return _base(scheme, const Color(0xFF1C1612));
  }

  static ThemeData _base(ColorScheme s, Color background) {
    final border = OutlineInputBorder(
      borderRadius: BorderRadius.circular(12),
      borderSide: BorderSide(color: AppColors.brownLight.withAlpha(180)),
    );
    return ThemeData(
      useMaterial3: true,
      colorScheme: s,
      scaffoldBackgroundColor: background,
      appBarTheme: AppBarTheme(
        backgroundColor: background,
        foregroundColor: s.onSurface,
        elevation: 0,
        scrolledUnderElevation: 0,
        centerTitle: true,
        iconTheme: IconThemeData(color: s.primary),
        titleTextStyle: TextStyle(
          color: s.primary,
          fontSize: 20,
          fontWeight: FontWeight.bold,
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: s.surface,
        border: border,
        enabledBorder: border,
        focusedBorder: border.copyWith(
          borderSide: BorderSide(color: s.primary, width: 1.6),
        ),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: s.primary,
          foregroundColor: s.onPrimary,
          minimumSize: const Size(160, 48),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        ),
      ),
      bottomNavigationBarTheme: BottomNavigationBarThemeData(
        backgroundColor: s.surface,
        selectedItemColor: s.primary,
        unselectedItemColor: s.onSurface.withAlpha(110),
        type: BottomNavigationBarType.fixed,
      ),
    );
  }
}
