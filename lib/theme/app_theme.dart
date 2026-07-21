import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AppColors {
  static const Color primary = Color(0xFFFFB77D);
  static const Color primaryContainer = Color(0xFFFF8C00);
  static const Color onPrimaryContainer = Color(0xFF623200);
  static const Color onPrimary = Color(0xFF4D2600);

  static const Color secondary = Color(0xFFDAC3A7);
  static const Color secondaryContainer = Color(0xFF574631);
  static const Color onSecondaryContainer = Color(0xFFCCB599);

  static const Color background = Color(0xFF121416);
  static const Color surface = Color(0xFF121416);

  static const Color surfaceLowest = Color(0xFF0C0E10);
  static const Color surfaceLow = Color(0xFF1A1C1E);
  static const Color surfaceContainer = Color(0xFF1E2022);
  static const Color surfaceHigh = Color(0xFF282A2C);
  static const Color surfaceHighest = Color(0xFF333537);

  static const Color outline = Color(0xFFA48C7A);
  static const Color outlineVariant = Color(0xFF564334);

  static const Color onSurface = Color(0xFFE2E2E5);
  static const Color onSurfaceVariant = Color(0xFFDDC1AE);

  static const Color accentGreen = Color(0xFF4ADE80);
  static const Color accentBlue = Color(0xFF60A5FA);
  static const Color accentRed = Color(0xFFF87171);
  static const Color accentCyan = Color(0xFF22D3EE);
}

class AppTheme {
  static ThemeData get darkTheme {
    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.dark,
      scaffoldBackgroundColor: AppColors.background,
      colorScheme: const ColorScheme.dark(
        primary: AppColors.primary,
        primaryContainer: AppColors.primaryContainer,
        onPrimaryContainer: AppColors.onPrimaryContainer,
        secondary: AppColors.secondary,
        secondaryContainer: AppColors.secondaryContainer,
        onSecondaryContainer: AppColors.onSecondaryContainer,
        surface: AppColors.surface,
        onSurface: AppColors.onSurface,
        onSurfaceVariant: AppColors.onSurfaceVariant,
        outline: AppColors.outline,
        outlineVariant: AppColors.outlineVariant,
      ),
      textTheme: TextTheme(
        displayLarge: GoogleFonts.inter(
          fontSize: 40,
          fontWeight: FontWeight.bold,
          color: AppColors.onSurface,
          letterSpacing: -0.5,
        ),
        headlineMedium: GoogleFonts.inter(
          fontSize: 22,
          fontWeight: FontWeight.w600,
          color: AppColors.onSurface,
        ),
        headlineSmall: GoogleFonts.inter(
          fontSize: 18,
          fontWeight: FontWeight.w600,
          color: AppColors.onSurface,
        ),
        bodyLarge: GoogleFonts.inter(
          fontSize: 16,
          fontWeight: FontWeight.w400,
          color: AppColors.onSurfaceVariant,
        ),
        bodyMedium: GoogleFonts.inter(
          fontSize: 14,
          fontWeight: FontWeight.w400,
          color: AppColors.onSurface,
        ),
        labelSmall: GoogleFonts.jetBrainsMono(
          fontSize: 12,
          fontWeight: FontWeight.w500,
          color: AppColors.onSurfaceVariant,
          letterSpacing: 0.5,
        ),
      ),
    );
  }
}
