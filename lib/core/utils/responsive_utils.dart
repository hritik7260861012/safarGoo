import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';

import '../constants/app_constants.dart';

enum ScreenSize { mobile, tablet, desktop, wide }

/// Responsive helpers shared by every screen.
abstract final class Responsive {
  static ScreenSize fromWidth(double width) {
    if (width < 600) return ScreenSize.mobile;
    if (width < 850) return ScreenSize.tablet;
    if (width < 1200) return ScreenSize.desktop;
    return ScreenSize.wide;
  }

  static ScreenSize of(BuildContext context) =>
      fromWidth(MediaQuery.sizeOf(context).width);

  static bool isMobile(BuildContext context) =>
      of(context) == ScreenSize.mobile;

  static bool isTablet(BuildContext context) =>
      of(context) == ScreenSize.tablet;

  static bool isDesktop(BuildContext context) {
    final size = of(context);
    return size == ScreenSize.desktop || size == ScreenSize.wide;
  }

  static bool isWide(BuildContext context) => of(context) == ScreenSize.wide;

  /// Horizontal page padding, scaled by breakpoint.
  static double pagePadding(double width) {
    if (width < 600) return AppSpacing.md;
    if (width < 850) return AppSpacing.lg;
    if (width < 1200) return AppSpacing.xl;
    return AppSpacing.xxl;
  }

  /// Number of columns for card grids.
  static int gridColumns(
    double width, {
    int mobile = 1,
    int tablet = 2,
    int desktop = 3,
    int wide = 4,
  }) {
    switch (fromWidth(width)) {
      case ScreenSize.mobile:
        return mobile;
      case ScreenSize.tablet:
        return tablet;
      case ScreenSize.desktop:
        return desktop;
      case ScreenSize.wide:
        return wide;
    }
  }

  /// Returns a card width that produces a clean [columns]-column layout.
  static double gridItemWidth(
    double availableWidth, {
    required int columns,
    double spacing = AppSpacing.md,
  }) {
    final safeColumns = math.max(1, columns);
    final totalSpacing = spacing * (safeColumns - 1);
    return math.max(0, (availableWidth - totalSpacing) / safeColumns);
  }

  /// Converts a design width into a clamped value for fluid type.
  static double clamp(double value, double min, double max) =>
      value.clamp(min, max);
}
