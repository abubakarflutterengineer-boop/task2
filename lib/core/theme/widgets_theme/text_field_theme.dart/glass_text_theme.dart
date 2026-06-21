import 'package:flutter/material.dart';

import '../../../constants/dark_colors.dart';
import '../../../constants/light_colors.dart';

class GlassFieldTheme {
  GlassFieldTheme._();

  static InputDecorationTheme light = InputDecorationTheme(
    filled: true,
    fillColor: Colors.white.withValues(alpha: 0.40),

    hintStyle: const TextStyle(color: LightColors.textSecondary),

    border: OutlineInputBorder(
      borderRadius: BorderRadius.circular(18),
      borderSide: BorderSide.none,
    ),

    enabledBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(18),
      borderSide: BorderSide(color: Colors.white.withValues(alpha: 0.60)),
    ),

    focusedBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(18),
      borderSide: const BorderSide(color: LightColors.primary, width: 1.5),
    ),
  );

  static InputDecorationTheme dark = InputDecorationTheme(
    filled: true,
    fillColor: Colors.white.withValues(alpha: 0.06),

    hintStyle: const TextStyle(color: DarkColors.textSecondary),

    border: OutlineInputBorder(
      borderRadius: BorderRadius.circular(18),
      borderSide: BorderSide.none,
    ),

    enabledBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(18),
      borderSide: BorderSide(color: Colors.white.withValues(alpha: 0.12)),
    ),

    focusedBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(18),
      borderSide: const BorderSide(color: DarkColors.primary, width: 1.5),
    ),
  );

  // Helper methods for custom widgets

  static Color glassColor(BuildContext context) {
    return Theme.of(context).brightness == Brightness.dark
        ? Colors.white.withValues(alpha: 0.06)
        : Colors.white.withValues(alpha: 0.40);
  }

  static Color borderColor(BuildContext context) {
    return Theme.of(context).brightness == Brightness.dark
        ? Colors.white.withValues(alpha: 0.12)
        : Colors.white.withValues(alpha: 0.60);
  }

  static Color iconColor(BuildContext context) {
    return Theme.of(context).brightness == Brightness.dark
        ? DarkColors.primary
        : LightColors.primary;
  }

  static Color eyeIconColor(BuildContext context) {
    return Theme.of(context).brightness == Brightness.dark
        ? DarkColors.primary
        : LightColors.primary;
  }

  static BoxShadow shadow(BuildContext context) {
    return BoxShadow(
      color: Theme.of(context).brightness == Brightness.dark
          ? Colors.black.withValues(alpha: 0.25)
          : Colors.black.withValues(alpha: 0.08),
      blurRadius: 20,
      spreadRadius: 1,
      offset: const Offset(0, 10),
    );
  }
}
