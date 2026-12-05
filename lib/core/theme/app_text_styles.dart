import 'package:material_ui/material_ui.dart';

/// Typography tokens for SAFARGOO.
///
/// Poppins is used for the Latin interface. Hind is declared as a fallback so
/// Devanagari text renders consistently on every platform.
abstract final class AppTextStyles {
  static const String fontFamily = 'Poppins';
  static const String hindiFontFamily = 'Hind';
  static const List<String> fallback = <String>[hindiFontFamily];

  static TextTheme build({
    required Color bodyColor,
    required Color displayColor,
  }) {
    return TextTheme(
      displayLarge: _style(
        size: 56,
        weight: FontWeight.w700,
        color: displayColor,
        height: 1.04,
        letterSpacing: -1.6,
      ),
      displayMedium: _style(
        size: 44,
        weight: FontWeight.w700,
        color: displayColor,
        height: 1.08,
        letterSpacing: -1.1,
      ),
      displaySmall: _style(
        size: 36,
        weight: FontWeight.w700,
        color: displayColor,
        height: 1.12,
        letterSpacing: -0.8,
      ),
      headlineLarge: _style(
        size: 32,
        weight: FontWeight.w700,
        color: displayColor,
        height: 1.16,
        letterSpacing: -0.6,
      ),
      headlineMedium: _style(
        size: 28,
        weight: FontWeight.w600,
        color: displayColor,
        height: 1.2,
        letterSpacing: -0.4,
      ),
      headlineSmall: _style(
        size: 24,
        weight: FontWeight.w600,
        color: displayColor,
        height: 1.25,
        letterSpacing: -0.2,
      ),
      titleLarge: _style(
        size: 20,
        weight: FontWeight.w600,
        color: displayColor,
        height: 1.3,
      ),
      titleMedium: _style(
        size: 17,
        weight: FontWeight.w600,
        color: displayColor,
        height: 1.35,
      ),
      titleSmall: _style(
        size: 15,
        weight: FontWeight.w600,
        color: displayColor,
        height: 1.4,
      ),
      bodyLarge: _style(
        size: 16,
        weight: FontWeight.w400,
        color: bodyColor,
        height: 1.6,
      ),
      bodyMedium: _style(
        size: 15,
        weight: FontWeight.w400,
        color: bodyColor,
        height: 1.6,
      ),
      bodySmall: _style(
        size: 13,
        weight: FontWeight.w400,
        color: bodyColor,
        height: 1.55,
      ),
      labelLarge: _style(
        size: 14,
        weight: FontWeight.w600,
        color: bodyColor,
        height: 1.2,
        letterSpacing: 0.2,
      ),
      labelMedium: _style(
        size: 12,
        weight: FontWeight.w600,
        color: bodyColor,
        height: 1.2,
        letterSpacing: 0.3,
      ),
      labelSmall: _style(
        size: 11,
        weight: FontWeight.w500,
        color: bodyColor,
        height: 1.2,
        letterSpacing: 0.4,
      ),
    );
  }

  static TextStyle _style({
    required double size,
    required FontWeight weight,
    required Color color,
    double? height,
    double? letterSpacing,
  }) {
    return TextStyle(
      fontFamily: fontFamily,
      fontFamilyFallback: fallback,
      fontSize: size,
      fontWeight: weight,
      color: color,
      height: height,
      letterSpacing: letterSpacing,
    );
  }
}
