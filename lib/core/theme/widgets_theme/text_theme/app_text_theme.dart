import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../../constants/light_colors.dart';
import '../../../constants/dark_colors.dart';

class AppTextTheme {
  static TextTheme light = TextTheme(
    // Screen Titles: Home, Today, Completed Tasks
    headlineLarge: GoogleFonts.poppins(
      fontSize: 28,
      fontWeight: FontWeight.w700,
      letterSpacing: -0.5,
      color: LightColors.textPrimary,
    ),

    // Section Titles: Upcoming, High Priority
    headlineMedium: GoogleFonts.poppins(
      fontSize: 22,
      fontWeight: FontWeight.w600,
      letterSpacing: -0.2,
      color: LightColors.textPrimary,
    ),

    // Task Titles
    titleLarge: GoogleFonts.poppins(
      fontSize: 18,
      fontWeight: FontWeight.w600,
      color: LightColors.textPrimary,
    ),

    // Buttons
    titleMedium: GoogleFonts.poppins(
      fontSize: 15,
      fontWeight: FontWeight.w700,
      color: LightColors.textPrimary,
    ),

    // Task Description
    bodyLarge: GoogleFonts.poppins(
      fontSize: 14,
      fontWeight: FontWeight.w400,
      height: 1.5,
      color: LightColors.textPrimary,
    ),

    // Metadata: dates, categories
    bodyMedium: GoogleFonts.poppins(
      fontSize: 13,
      fontWeight: FontWeight.w400,
      color: LightColors.textSecondary,
    ),

    // Small Labels
    bodySmall: GoogleFonts.poppins(
      fontSize: 12,
      fontWeight: FontWeight.w400,
      color: LightColors.textSecondary,
    ),

    // Hints
    labelMedium: GoogleFonts.poppins(
      fontSize: 12,
      fontWeight: FontWeight.w500,
      color: LightColors.primary,
    ),
  );

  static TextTheme dark = TextTheme(
    // Screen Titles
    headlineLarge: GoogleFonts.poppins(
      fontSize: 28,
      fontWeight: FontWeight.w700,
      letterSpacing: -0.5,
      color: DarkColors.textPrimary,
    ),

    // Section Titles
    headlineMedium: GoogleFonts.poppins(
      fontSize: 22,
      fontWeight: FontWeight.w600,
      letterSpacing: -0.2,
      color: DarkColors.textPrimary,
    ),

    // Task Titles
    titleLarge: GoogleFonts.poppins(
      fontSize: 18,
      fontWeight: FontWeight.w600,
      color: DarkColors.textPrimary,
    ),

    // Buttons
    titleMedium: GoogleFonts.poppins(
      fontSize: 15,
      fontWeight: FontWeight.w600,
      color: DarkColors.textPrimary,
    ),

    // Task Description
    bodyLarge: GoogleFonts.poppins(
      fontSize: 14,
      fontWeight: FontWeight.w400,
      height: 1.5,
      color: DarkColors.textPrimary,
    ),

    // Metadata
    bodyMedium: GoogleFonts.poppins(
      fontSize: 13,
      fontWeight: FontWeight.w400,
      color: DarkColors.textSecondary,
    ),

    // Small Labels
    bodySmall: GoogleFonts.poppins(
      fontSize: 12,
      fontWeight: FontWeight.w400,
      color: DarkColors.textSecondary,
    ),

    // Hints
    labelMedium: GoogleFonts.poppins(
      fontSize: 12,
      fontWeight: FontWeight.w500,
      color: DarkColors.textSecondary,
    ),
  );
}