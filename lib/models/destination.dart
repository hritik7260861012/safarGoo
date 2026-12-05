import 'package:material_ui/material_ui.dart';

/// A travel destination card model.
class Destination {
  const Destination({
    required this.id,
    required this.nameKey,
    required this.taglineKey,
    required this.icon,
  });

  final String id;
  final String nameKey;
  final String taglineKey;
  final IconData icon;
}
