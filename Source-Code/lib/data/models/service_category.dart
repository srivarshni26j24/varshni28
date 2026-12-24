import 'package:material_ui/material_ui.dart';

class ServiceCategory {
  const ServiceCategory({
    required this.id,
    required this.title,
    required this.description,
    required this.icon,
    required this.accentColor,
  });

  final String id;
  final String title;
  final String description;
  final IconData icon;
  final Color accentColor;
}
