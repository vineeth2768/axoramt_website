import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import 'app_colors.dart';

/// Typography: Barlow Condensed for bold industrial headlines (close to the
/// squared, extended letterforms of the logo) and Barlow for body copy.
class AppText {
  AppText._();

  static TextStyle display({
    double size = 64,
    Color color = AppColors.text,
    FontWeight weight = FontWeight.w700,
    double height = 0.95,
    double letterSpacing = 0.5,
  }) =>
      GoogleFonts.barlowCondensed(
        fontSize: size,
        fontWeight: weight,
        color: color,
        height: height,
        letterSpacing: letterSpacing,
      );

  static TextStyle eyebrow({Color color = AppColors.copper, double size = 14}) =>
      GoogleFonts.barlowCondensed(
        fontSize: size,
        fontWeight: FontWeight.w600,
        color: color,
        letterSpacing: 2.4,
      );

  static TextStyle body({
    double size = 16,
    Color color = AppColors.textMuted,
    FontWeight weight = FontWeight.w400,
    double height = 1.6,
  }) =>
      GoogleFonts.barlow(
        fontSize: size,
        color: color,
        fontWeight: weight,
        height: height,
      );

  static TextStyle label({
    double size = 15,
    Color color = AppColors.text,
    FontWeight weight = FontWeight.w600,
    double letterSpacing = 1.2,
  }) =>
      GoogleFonts.barlowCondensed(
        fontSize: size,
        color: color,
        fontWeight: weight,
        letterSpacing: letterSpacing,
      );
}

class AppTheme {
  AppTheme._();

  static ThemeData light() {
    final colorScheme = ColorScheme.fromSeed(
      seedColor: AppColors.steel,
      brightness: Brightness.light,
    ).copyWith(
      primary: AppColors.steel,
      onPrimary: AppColors.white,
      secondary: AppColors.copper,
      onSecondary: AppColors.white,
      tertiary: AppColors.silver,
      surface: AppColors.white,
      onSurface: AppColors.text,
      error: AppColors.error,
      outline: AppColors.border,
    );

    final baseText = GoogleFonts.barlowTextTheme().apply(
      bodyColor: AppColors.text,
      displayColor: AppColors.text,
    );

    final textTheme = baseText.copyWith(
      displayLarge: AppText.display(size: 88),
      displayMedium: AppText.display(size: 64),
      displaySmall: AppText.display(size: 48),
      headlineLarge: AppText.display(size: 40, height: 1.05),
      headlineMedium: AppText.display(size: 32, height: 1.1),
      headlineSmall: AppText.display(size: 26, height: 1.1),
      titleLarge: AppText.label(size: 22, letterSpacing: 0.4),
      titleMedium: AppText.label(size: 18, letterSpacing: 0.4),
      titleSmall: AppText.label(size: 15, letterSpacing: 0.6),
      bodyLarge: AppText.body(size: 18, color: AppColors.text),
      bodyMedium: AppText.body(size: 16),
      bodySmall: AppText.body(size: 14),
      labelLarge: AppText.label(size: 15),
    );

    // Square-edged buttons: industrial, not "app-like".
    const shape = RoundedRectangleBorder(borderRadius: BorderRadius.zero);
    const padding = EdgeInsets.symmetric(horizontal: 28, vertical: 20);

    return ThemeData(
      useMaterial3: true,
      colorScheme: colorScheme,
      scaffoldBackgroundColor: AppColors.white,
      textTheme: textTheme,
      dividerColor: AppColors.border,
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColors.copper,
          foregroundColor: AppColors.white,
          elevation: 0,
          shape: shape,
          padding: padding,
          textStyle: AppText.label(size: 15, letterSpacing: 1.6),
        ).copyWith(
          backgroundColor: WidgetStateProperty.resolveWith(
            (states) => states.contains(WidgetState.hovered)
                ? AppColors.copperDark
                : AppColors.copper,
          ),
        ),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          foregroundColor: AppColors.steel,
          shape: shape,
          padding: padding,
          side: const BorderSide(color: AppColors.steel, width: 1.5),
          textStyle: AppText.label(size: 15, letterSpacing: 1.6),
        ),
      ),
      textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(
          foregroundColor: AppColors.copper,
          shape: shape,
          textStyle: AppText.label(size: 15, letterSpacing: 1.4),
        ),
      ),
      snackBarTheme: SnackBarThemeData(
        behavior: SnackBarBehavior.floating,
        backgroundColor: AppColors.steelDark,
        contentTextStyle: AppText.body(color: AppColors.white, size: 15),
      ),
    );
  }

  /// Square, outlined input style used by forms and search fields.
  static InputDecoration inputDecoration({
    required String label,
    String? hint,
    Widget? prefixIcon,
    Widget? suffixIcon,
  }) {
    const radius = BorderRadius.zero;
    return InputDecoration(
      labelText: label,
      hintText: hint,
      prefixIcon: prefixIcon,
      suffixIcon: suffixIcon,
      filled: true,
      fillColor: AppColors.white,
      labelStyle: AppText.body(size: 15),
      hintStyle: AppText.body(size: 15, color: AppColors.silver),
      contentPadding:
          const EdgeInsets.symmetric(horizontal: 18, vertical: 18),
      border: const OutlineInputBorder(
        borderRadius: radius,
        borderSide: BorderSide(color: AppColors.border),
      ),
      enabledBorder: const OutlineInputBorder(
        borderRadius: radius,
        borderSide: BorderSide(color: AppColors.border),
      ),
      focusedBorder: const OutlineInputBorder(
        borderRadius: radius,
        borderSide: BorderSide(color: AppColors.copper, width: 1.6),
      ),
      errorBorder: const OutlineInputBorder(
        borderRadius: radius,
        borderSide: BorderSide(color: AppColors.error),
      ),
      focusedErrorBorder: const OutlineInputBorder(
        borderRadius: radius,
        borderSide: BorderSide(color: AppColors.error, width: 1.6),
      ),
    );
  }
}
