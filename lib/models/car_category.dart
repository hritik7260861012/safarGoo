import 'package:material_ui/material_ui.dart';

/// A vehicle category shown on the home screen and used by listing filters.
class CarCategory {
  const CarCategory({
    required this.id,
    required this.nameKey,
    required this.icon,
  });

  final String id;
  final String nameKey;
  final IconData icon;
}
