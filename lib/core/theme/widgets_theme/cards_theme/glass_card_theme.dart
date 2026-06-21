import 'package:flutter/material.dart';

import '../../../constants/light_colors.dart';
import '../../../constants/dark_colors.dart';

class GlassCardTheme {
  GlassCardTheme._();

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
        : Colors.white.withValues(alpha: 0.40);
  }

  static List<BoxShadow> shadow(BuildContext context) {
    return [
      BoxShadow(
        color: Colors.black.withValues(alpha: isDark(context) ? 0.25 : 0.08),
        blurRadius: 20,
        offset: const Offset(0, 10),
      ),
    ];
  }

  static Color glow(BuildContext context) {
    return isDark(context)
        ? DarkColors.primary.withValues(alpha: 0.12)
        : LightColors.primary.withValues(alpha: 0.10);
  }
}
