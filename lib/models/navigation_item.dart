import 'package:material_ui/material_ui.dart';

/// A public navigation entry. Labels are localization keys.
class NavigationItem {
  const NavigationItem({
    required this.labelKey,
    required this.icon,
    required this.path,
    this.matchPrefix,
  });

  final String labelKey;
  final IconData icon;
  final String path;

  /// Optional prefix used for active-state matching (for example `/cars`).
  final String? matchPrefix;
}
