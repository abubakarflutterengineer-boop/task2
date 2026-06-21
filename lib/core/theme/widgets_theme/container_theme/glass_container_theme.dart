import 'package:flutter/material.dart';

import '../../../constants/light_colors.dart';
import '../../../constants/dark_colors.dart';

class GlassContainerTheme {
  GlassContainerTheme._();

  static bool isDark(BuildContext context) {
    return Theme.of(context).brightness == Brightness.dark;
  }

  static Color background(BuildContext context) {
    return isDark(context)
        ? Colors.white.withValues(alpha: 0.08)
        : Colors.white.withValues(alpha: 0.30);
  }

  static Color border(BuildContext context) {
    return isDark(context)
        ? Colors.white.withValues(alpha: 0.12)
        : Colors.white.withValues(alpha: 0.45);
  }

  static List<BoxShadow> shadow(BuildContext context) {
    return [
      BoxShadow(
        color: isDark(context)
            ? Colors.black.withValues(alpha: 0.25)
            : Colors.black.withValues(alpha: 0.08),
        blurRadius: 20,
        spreadRadius: 1,
        offset: const Offset(0, 10),
      ),
    ];
  }

  static LinearGradient gradient(BuildContext context) {
    return LinearGradient(
      begin: Alignment.topLeft,
      end: Alignment.bottomRight,
      colors: isDark(context)
          ? [
              Colors.white.withValues(alpha: 0.10),
              Colors.white.withValues(alpha: 0.04),
            ]
          : [
              Colors.white.withValues(alpha: 0.55),
              Colors.white.withValues(alpha: 0.18),
            ],
    );
  }

  static Color glowColor(BuildContext context) {
    return isDark(context)
        ? DarkColors.primary.withValues(alpha: 0.15)
        : LightColors.primary.withValues(alpha: 0.12);
  }
}