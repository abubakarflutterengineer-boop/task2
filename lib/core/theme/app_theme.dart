import 'package:flutter/material.dart';

import '../constants/light_colors.dart';
import '../constants/dark_colors.dart';

import '../../core/theme/widgets_theme/text_theme/app_text_theme.dart';
import '../../core/theme/widgets_theme/buttons_theme/primary_button_theme.dart';
import '../../core/theme/widgets_theme/text_field_theme.dart/glass_text_theme.dart';
import '../../core/theme/widgets_theme/buttons_theme/text_button_theme.dart';
import '../../core/theme/widgets_theme/buttons_theme/app_eye_icon_theme.dart';

class AppTheme {
  AppTheme._();
  //light theme is here
  static final ThemeData lightTheme = ThemeData(
    useMaterial3: true,
    brightness: Brightness.light,

    scaffoldBackgroundColor: LightColors.background,

    colorScheme: const ColorScheme.light(
      brightness: Brightness.light,

      primary: LightColors.primary,
      secondary: LightColors.secondary,
      surface: LightColors.surface,
      error: LightColors.error,
      onPrimary: LightColors.textPrimary,
      onSecondary: LightColors.textPrimary,
      onSurface: LightColors.textPrimary,
    ),

    textTheme: AppTextTheme.light,

    elevatedButtonTheme: ElevatedButtonThemeData(
      style: PrimaryButtonTheme.light,
    ),

    inputDecorationTheme: GlassFieldTheme.light,

    textButtonTheme: AppTextButtonTheme.lightTextButtonTheme,

    iconButtonTheme: AppEyeIconTheme.lightIconButtonTheme,

    dividerColor: LightColors.border,
  );
  //dark theme is here
  static final ThemeData darkTheme = ThemeData(
    useMaterial3: true,
    brightness: Brightness.dark,

    scaffoldBackgroundColor: DarkColors.background,

    colorScheme: const ColorScheme.dark(
      brightness: Brightness.dark,

      primary: DarkColors.primary,
      secondary: DarkColors.secondary,
      surface: DarkColors.surface,
      error: DarkColors.error,
      onPrimary: DarkColors.textPrimary,
      onSecondary: DarkColors.textPrimary,
      onSurface: DarkColors.textPrimary,
    ),

    textTheme: AppTextTheme.dark,

    elevatedButtonTheme: ElevatedButtonThemeData(
      style: PrimaryButtonTheme.dark,
    ),

    inputDecorationTheme: GlassFieldTheme.dark,

    textButtonTheme: AppTextButtonTheme.darkTextButtonTheme,

    iconButtonTheme: AppEyeIconTheme.darkIconButtonTheme,

    dividerColor: DarkColors.border,
  );
}
