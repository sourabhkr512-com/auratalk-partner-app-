import 'package:flutter/material.dart';

class AppColors {
  static const Color primary = Color(0xFFE8624A);
  static const Color primaryLight = Color(0xFFF4A28C);
  static const Color primaryVeryLight = Color(0xFFFFF0ED);
  static const Color primaryBackground = Color(0xFFFFF5F3);
  static const Color secondary = Color(0xFFFF8C69);
  static const Color dark = Color(0xFF1A1A2E);
  static const Color grey = Color(0xFF888888);
  static const Color lightGrey = Color(0xFFF5F5F5);
  static const Color borderColor = Color(0xFFE8E8E8);
  static const Color success = Color(0xFF4CAF50);
  static const Color warning = Color(0xFFFFB74D);
  static const Color white = Colors.white;
  static const Color cardBg = Color(0xFFFAFAFA);

  static const LinearGradient primaryGradient = LinearGradient(
    colors: [Color(0xFFE8624A), Color(0xFFFF8C69)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static const LinearGradient bgGradient = LinearGradient(
    colors: [Color(0xFFFFF5F3), Color(0xFFFFEDE8)],
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
  );
}

class AppTextStyles {
  static const TextStyle heading1 = TextStyle(
    fontSize: 28,
    fontWeight: FontWeight.w700,
    color: AppColors.dark,
    height: 1.3,
  );

  static const TextStyle heading2 = TextStyle(
    fontSize: 22,
    fontWeight: FontWeight.w700,
    color: AppColors.dark,
    height: 1.3,
  );

  static const TextStyle heading3 = TextStyle(
    fontSize: 18,
    fontWeight: FontWeight.w600,
    color: AppColors.dark,
  );

  static const TextStyle body = TextStyle(
    fontSize: 14,
    fontWeight: FontWeight.w400,
    color: AppColors.grey,
    height: 1.5,
  );

  static const TextStyle bodyMedium = TextStyle(
    fontSize: 14,
    fontWeight: FontWeight.w500,
    color: AppColors.dark,
  );

  static const TextStyle caption = TextStyle(
    fontSize: 12,
    fontWeight: FontWeight.w400,
    color: AppColors.grey,
  );

  static const TextStyle button = TextStyle(
    fontSize: 16,
    fontWeight: FontWeight.w600,
    color: Colors.white,
    letterSpacing: 0.5,
  );
}

class AppSpacing {
  static const double xs = 4.0;
  static const double sm = 8.0;
  static const double md = 16.0;
  static const double lg = 24.0;
  static const double xl = 32.0;
  static const double xxl = 48.0;
}

class AppRadius {
  static const double sm = 8.0;
  static const double md = 12.0;
  static const double lg = 16.0;
  static const double xl = 20.0;
  static const double xxl = 30.0;
  static const double circle = 100.0;
}
