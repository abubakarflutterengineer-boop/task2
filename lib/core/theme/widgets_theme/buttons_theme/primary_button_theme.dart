import 'package:flutter/material.dart';

import '../../../constants/light_colors.dart';
import '../../../constants/dark_colors.dart';

class PrimaryButtonTheme {
  PrimaryButtonTheme._();

  // LIGHT THEME BUTTON STYLE
  static final ButtonStyle light = ElevatedButton.styleFrom(
    backgroundColor: LightColors.primary,
    foregroundColor: Colors.white,
    elevation: 0,
    padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 20),
    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
    textStyle: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
  );

  // DARK THEME BUTTON STYLE
  static final ButtonStyle dark = ElevatedButton.styleFrom(
    backgroundColor: DarkColors.primary,
    foregroundColor: Colors.black,
    elevation: 0,
    padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 20),
    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
    textStyle: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
  );
}
