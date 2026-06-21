import 'package:flutter/material.dart';

import '../../../constants/light_colors.dart';
import '../../../constants/dark_colors.dart';

class NeumorphicCardTheme {
  NeumorphicCardTheme._();

  static Color background(BuildContext context) {
    return Theme.of(context).brightness == Brightness.dark
        ? DarkColors.surface
        : LightColors.surface;
  }

  static List<BoxShadow> normal(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return [
      BoxShadow(
        color: isDark ? Colors.black.withValues(alpha: 0.6) : Colors.grey.shade300,
        offset: const Offset(6, 6),
        blurRadius: 15,
      ),
      BoxShadow(
        color: isDark ? Colors.white.withValues(alpha: 0.05) : Colors.white,
        offset: const Offset(-6, -6),
        blurRadius: 15,
      ),
    ];
  }

  static List<BoxShadow> pressed(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return [
      BoxShadow(
        color: isDark ? Colors.black.withValues(alpha: 0.4) : Colors.grey.shade400,
        offset: const Offset(2, 2),
        blurRadius: 6,
      ),
    ];
  }
}
