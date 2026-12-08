import 'package:flutter/material.dart';

/// Single source of color tokens for the app.
abstract class AppColors {
  static const primary = Color(0xFF1E3A8A); // deep navy
  static const primaryLight = Color(0xFF2F6FED);
  static const accent = Color(0xFF1AAE9F); // teal, from the app icon

  static const background = Color(0xFFF3F6FB);
  static const surface = Colors.white;
  static const textPrimary = Color(0xFF14213D);
  static const textSecondary = Color(0xFF6B7280);
  static const divider = Color(0xFFE5E9F2);

  static const success = Color(0xFF16A34A);
  static const danger = Color(0xFFE11D48);
  static const warning = Color(0xFFF59E0B);
  static const call = Color(0xFF16A34A);

  static const headerGradient = LinearGradient(
    colors: [Color(0xFF1E3A8A), Color(0xFF2F6FED)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  /// Avatar palette (taken from the app icon petals), picked per district.
  static const petals = <Color>[
    Color(0xFFF2546F),
    Color(0xFFFF2D25),
    Color(0xFF8CBB25),
    Color(0xFF1AC24B),
    Color(0xFF1FA59F),
    Color(0xFF2483F7),
    Color(0xFF8680DA),
    Color(0xFFEB7CB8),
  ];

  static Color forKey(String key) =>
      petals[key.codeUnits.fold<int>(0, (a, b) => a + b) % petals.length];
}
