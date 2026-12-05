import 'package:material_ui/material_ui.dart';

/// Global, non-localized constants for SAFARGOO.
abstract final class AppConstants {
  static const String appName = 'SAFARGOO';
  static const String legalName = 'SAFARGOO';
  static const String version = '1.0.0';
  static const String phaseLabel = 'Phase 1';

  /// Maximum width used for wide marketing and dashboard content.
  static const double maxContentWidth = 1240;

  /// Maximum width used for single-column forms.
  static const double maxFormWidth = 620;

  /// Maximum width used for reading-heavy legal copy.
  static const double maxReadingWidth = 760;

  static const Duration fast = Duration(milliseconds: 160);
  static const Duration medium = Duration(milliseconds: 280);
  static const Duration splash = Duration(milliseconds: 900);

  /// Height of the fixed public header on mobile.
  static const double mobileHeaderHeight = 64;
}

/// A single 4px-based spacing scale used across the design system.
abstract final class AppSpacing {
  static const double xxs = 4;
  static const double xs = 8;
  static const double sm = 12;
  static const double md = 16;
  static const double lg = 24;
  static const double xl = 32;
  static const double xxl = 48;
  static const double xxxl = 64;
}

/// Corner radii tokens.
abstract final class AppRadius {
  static const double xs = 8;
  static const double sm = 12;
  static const double md = 16;
  static const double lg = 20;
  static const double xl = 28;
  static const double pill = 999;

  static const BorderRadius xsAll = BorderRadius.all(Radius.circular(xs));
  static const BorderRadius smAll = BorderRadius.all(Radius.circular(sm));
  static const BorderRadius mdAll = BorderRadius.all(Radius.circular(md));
  static const BorderRadius lgAll = BorderRadius.all(Radius.circular(lg));
  static const BorderRadius xlAll = BorderRadius.all(Radius.circular(xl));
  static const BorderRadius pillAll = BorderRadius.all(Radius.circular(pill));
}

/// Responsive breakpoints.
///
/// mobile: 320-599, tablet: 600-849, desktop: 850-1199, wide: 1200+.
abstract final class AppBreakpoints {
  static const double mobileMax = 599;
  static const double tabletMax = 849;
  static const double desktopMax = 1199;
}
