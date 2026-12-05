import 'package:material_ui/material_ui.dart';

/// The SAFARGOO brand palette.
///
/// The palette is intentionally small: a deep travel green, a warm gold
/// accent, a calm off-white canvas and a small set of semantic colors.
abstract final class AppColors {
  // Brand
  static const Color primary = Color(0xFF0D6B5C);
  static const Color primaryDark = Color(0xFF084C42);
  static const Color primaryDeep = Color(0xFF063B34);
  static const Color primarySoft = Color(0xFFD9EFE9);
  static const Color primaryContainer = Color(0xFFCDEAE3);

  static const Color accent = Color(0xFFFFB547);
  static const Color accentSoft = Color(0xFFFFE9C7);
  static const Color accentDeep = Color(0xFFC77A00);

  // Surfaces (light)
  static const Color background = Color(0xFFF7F9F8);
  static const Color surface = Color(0xFFFFFFFF);
  static const Color surfaceMuted = Color(0xFFF0F4F2);
  static const Color surfaceSunken = Color(0xFFE9EFEC);

  // Text (light)
  static const Color textDark = Color(0xFF1C2522);
  static const Color textSecondary = Color(0xFF64716B);
  static const Color textTertiary = Color(0xFF8A968F);

  // Lines
  static const Color border = Color(0xFFDCE4E0);
  static const Color borderSoft = Color(0xFFEAF0ED);

  // Semantic
  static const Color success = Color(0xFF1E8E5A);
  static const Color successSoft = Color(0xFFDCF3E6);
  static const Color warning = Color(0xFFB26A00);
  static const Color warningSoft = Color(0xFFFFEFD2);
  static const Color error = Color(0xFFB3261E);
  static const Color errorSoft = Color(0xFFFBE3E1);
  static const Color info = Color(0xFF2563EB);
  static const Color infoSoft = Color(0xFFE1EAFF);

  // Surfaces (dark)
  static const Color darkBackground = Color(0xFF0B1210);
  static const Color darkSurface = Color(0xFF101A17);
  static const Color darkSurfaceMuted = Color(0xFF16221E);
  static const Color darkSurfaceSunken = Color(0xFF1D2B26);
  static const Color darkBorder = Color(0xFF2C3B35);
  static const Color darkText = Color(0xFFE8EFEC);
  static const Color darkTextSecondary = Color(0xFFA5B3AD);
  static const Color darkPrimary = Color(0xFF5FD3BC);

  // Gradients used by the illustration system.
  static const List<Color> heroGradient = <Color>[
    Color(0xFF0F7565),
    Color(0xFF084C42),
    Color(0xFF062F2A),
  ];

  static const List<Color> primaryGradient = <Color>[
    Color(0xFF12816F),
    Color(0xFF0D6B5C),
  ];

  static const List<Color> goldGradient = <Color>[
    Color(0xFFFFC86B),
    Color(0xFFFFB547),
  ];

  /// Category illustration palettes, keyed by category id.
  static const Map<String, List<Color>> categoryGradients =
      <String, List<Color>>{
    'hatchback': <Color>[Color(0xFF1B8A76), Color(0xFF0A574C)],
    'sedan': <Color>[Color(0xFF3B6EA5), Color(0xFF1E3E63)],
    'suv': <Color>[Color(0xFF9A6A3A), Color(0xFF5D3E1F)],
    'muv': <Color>[Color(0xFF7A5AA6), Color(0xFF43315E)],
    'luxury': <Color>[Color(0xFF2F3640), Color(0xFF14181D)],
    'premium': <Color>[Color(0xFFB0853B), Color(0xFF6B4E1C)],
    'other': <Color>[Color(0xFF4C6B62), Color(0xFF293D37)],
  };

  /// Destination illustration palettes, keyed by destination id.
  static const Map<String, List<Color>> destinationGradients =
      <String, List<Color>>{
    'jaipur': <Color>[Color(0xFFE08A6B), Color(0xFF9C4A36)],
    'delhi': <Color>[Color(0xFF6D7FA8), Color(0xFF3A4766)],
    'agra': <Color>[Color(0xFFD9A06A), Color(0xFF8E5A2E)],
    'udaipur': <Color>[Color(0xFF5E9BB5), Color(0xFF2F5F76)],
    'mumbai': <Color>[Color(0xFF4F8FA0), Color(0xFF23515E)],
    'goa': <Color>[Color(0xFF2FA39B), Color(0xFF14625D)],
    'manali': <Color>[Color(0xFF6E8FA8), Color(0xFF344E63)],
    'varanasi': <Color>[Color(0xFFC08A4E), Color(0xFF7A4E24)],
  };
}
