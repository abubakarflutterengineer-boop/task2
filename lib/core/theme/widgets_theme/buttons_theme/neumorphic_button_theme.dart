import 'package:flutter/material.dart';

import '../../../constants/light_colors.dart';
import '../../../constants/dark_colors.dart';

class NeumorphicButtonTheme {
  NeumorphicButtonTheme._();

  static Color background(BuildContext context) {
    return Theme.of(context).brightness == Brightness.dark
        ? DarkColors.surface
        : LightColors.surface;
  }

  static Color textColor(BuildContext context) {
    return Theme.of(context).brightness == Brightness.dark
        ? DarkColors.textPrimary
        : LightColors.textPrimary;
  }

  static Color iconColor(BuildContext context) {
    return Theme.of(context).brightness == Brightness.dark
        ? DarkColors.primary
        : LightColors.primary;
  }

  static List<BoxShadow> normal(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return [
      BoxShadow(
        color: isDark ? Colors.black.withValues(alpha: 0.6) : Colors.grey.shade300,
        offset: const Offset(6, 6),
        blurRadius: 12,
      ),
      BoxShadow(
        color: isDark ? Colors.white.withValues(alpha: 0.04) : Colors.white,
        offset: const Offset(-6, -6),
        blurRadius: 12,
      ),
    ];
  }

  static List<BoxShadow> pressed(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return [
      BoxShadow(
        color: isDark ? Colors.black.withValues(alpha: 0.5) : Colors.grey.shade400,
        offset: const Offset(2, 2),
        blurRadius: 5,
      ),
      BoxShadow(
        color: isDark ? Colors.white.withValues(alpha: 0.03) : Colors.white,
        offset: const Offset(-2, -2),
        blurRadius: 5,
      ),
    ];
  }
}
