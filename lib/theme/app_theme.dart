import 'package:flutter/material.dart';

class AppColors {
  static const Color primary = Color(0xFF6366f1);
  static const Color primaryDark = Color(0xFF4338ca);
  static const Color primaryLight = Color(0xFF8b5cf6);
  static const Color secondary = Color(0xFF06b6d4);
  static const Color accent = Color(0xFFf59e0b);
  static const Color success = Color(0xFF10b981);
  static const Color danger = Color(0xFFef4444);
  static const Color dark = Color(0xFF0f172a);
  static const Color gray = Color(0xFF64748b);
  static const Color light = Color(0xFFf8fafc);
  static const Color white = Color(0xFFFFFFFF);

  static const LinearGradient primaryGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [primary, primaryDark],
  );

  static const LinearGradient lightGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [primaryLight, primary],
  );

  static const LinearGradient secondaryGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [Color(0xFF06b6d4), Color(0xFF0891b2)],
  );

  static const LinearGradient accentGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [Color(0xFFf59e0b), Color(0xFFd97706)],
  );

  static const LinearGradient successGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [Color(0xFF10b981), Color(0xFF059669)],
  );

  static const LinearGradient dangerGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [Color(0xFFef4444), Color(0xFFdc2626)],
  );
}


class AppFonts {
  static const String primaryFont = 'Segoe UI';
  static const List<String> fontFallbacks = [
    '-apple-system',
    'BlinkMacSystemFont',
    'Segoe UI',
    'Roboto',
    'sans-serif',
  ];
}

ThemeData getAppTheme() {
  return ThemeData(
    useMaterial3: true,
    fontFamily: AppFonts.primaryFont,
    colorScheme: ColorScheme.fromSeed(seedColor: AppColors.primary),
    scaffoldBackgroundColor: AppColors.light,
    textTheme: const TextTheme(
      bodyMedium: TextStyle(color: AppColors.dark),
    ),
  );
}