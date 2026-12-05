import 'package:material_ui/material_ui.dart';

/// A module inside a role dashboard.
///
/// Dashboards are stateful shells that swap the visible module. Each module
/// builder returns the panel body; the shell supplies navigation chrome.
class DashboardModule {
  const DashboardModule({
    required this.id,
    required this.labelKey,
    required this.icon,
    required this.builder,
    this.descriptionKey,
  });

  final String id;
  final String labelKey;
  final IconData icon;
  final WidgetBuilder builder;
  final String? descriptionKey;
}
