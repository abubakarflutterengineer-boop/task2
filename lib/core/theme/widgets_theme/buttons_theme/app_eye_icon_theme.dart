import 'package:flutter/material.dart';
import '../../../constants/light_colors.dart';
import '../../../constants/dark_colors.dart';

class AppEyeIconTheme {
  static IconButtonThemeData lightIconButtonTheme = IconButtonThemeData(
    style: IconButton.styleFrom(
      foregroundColor: LightColors.primary,
      iconSize: 22,
      padding: const EdgeInsets.all(8),
      shape: BeveledRectangleBorder(borderRadius: BorderRadius.circular(12)),
    ),
  );
  static IconButtonThemeData darkIconButtonTheme = IconButtonThemeData(
    style: IconButton.styleFrom(
      foregroundColor: DarkColors.primary,
      iconSize: 22,
      padding: const EdgeInsets.all(8),
      shape: BeveledRectangleBorder(borderRadius: BorderRadius.circular(12)),
    ),
  );
}
