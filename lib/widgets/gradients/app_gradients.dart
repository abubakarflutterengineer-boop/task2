import 'package:flutter/material.dart';
import '../../core/constants/accent_colors.dart';

class AppGradient {
  AppGradient._();
  //light mode colors are here
  static const LinearGradient lightBackground = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [
      Color(0xFFFFF7ED),
      Color(0xFFF2F6FA),
      Color(0xFFEAF0F8),
      Color(0xFFFFFFFF),
    ],
    stops: [0.0, 0.35, 0.7, 1.0],
  );
  //dark mode colors are here
  static const LinearGradient darkBackground = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [
      Color(0xFF070B14),
      Color(0xFF0B1630),
      Color(0xFF111B3A),
      Color(0xFF0F1418),
    ],
    stops: [0.0, 0.35, 0.7, 1.0],
  );
  //galss navy is here
  static LinearGradient glassOverlay(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return LinearGradient(
      begin: Alignment.topLeft,
      end: Alignment.bottomRight,
      colors: isDark
          ? [
              Colors.white.withValues(alpha: 0.12),
              Colors.white.withValues(alpha: 0.06),
              Colors.transparent,
            ]
          : [
              Colors.white.withValues(alpha: 0.60),
              Colors.white.withValues(alpha: 0.25),
              Colors.transparent,
            ],
      stops: const [0.0, 0.6, 1.0],
    );
  }

  //background resolver is here
  static LinearGradient background(BuildContext context) {
    return Theme.of(context).brightness == Brightness.dark
        ? darkBackground
        : lightBackground;
  }

  //accent glow is here
  static LinearGradient accentGlow = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [
      AccentColors.primary.withValues(alpha: 0.25),
      AccentColors.soft.withValues(alpha: 0.10),
      Colors.transparent,
    ],
  );
  static LinearGradient cta = LinearGradient(
    begin: Alignment.centerLeft,
    end: Alignment.centerRight,
    colors: [AccentColors.highlight, AccentColors.highlightSoft],
  );
}
