import 'package:flutter/material.dart';

class AppColors {
  AppColors._();

  static const Color background = Color(0xFFF5F6FA);
  static const Color surface = Color(0xFFFFFFFF);
  static const Color primary = Color(0xFF000000);
  static const Color primaryText = Color(0xFF0F172A);
  static const Color secondaryText = Color(0xFF64748B);
  static const Color border = Color(0xFFE2E8F0);
  static const Color divider = Color(0xFFF1F5F9);

  static const Color live = Color(0xFFEF4444);
  static const Color liveLight = Color(0xFFFEE2E2);

  static const Color accent = Color(0xFF818CF8);
  static const Color accentLight = Color(0xFFE0E7FF);
  static const Color accentMid = Color(0xFFA5B4FC);

  static const Color success = Color(0xFF22C55E);
  static const Color successLight = Color(0xFFDCFCE7);

  static const Color warning = Color(0xFFF59E0B);
  static const Color warningLight = Color(0xFFFEF3C7);

  static const Color error = Color(0xFFEF4444);

  static const Color cardShadow = Color(0x0A000000);
  static const Color overlayDark = Color(0x80000000);

  static const List<Color> avatarColors = [
    Color(0xFF6366F1),
    Color(0xFF8B5CF6),
    Color(0xFF06B6D4),
    Color(0xFF10B981),
    Color(0xFFF59E0B),
    Color(0xFFEF4444),
    Color(0xFFEC4899),
    Color(0xFF14B8A6),
  ];

  static Color avatarColorFor(String name) {
    final index = name.isNotEmpty ? name.codeUnitAt(0) % avatarColors.length : 0;
    return avatarColors[index];
  }
}
