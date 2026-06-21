import 'package:flutter/material.dart';

class AppForgotPasswordTheme {
  static Color background(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return isDark ? Colors.grey[900]! : Colors.white;
  }

  static BorderRadius borderRadius = BorderRadius.circular(14);
}
