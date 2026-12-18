import 'package:material_ui/material_ui.dart';

/// A short "what I bring" highlight shown in the About section.
class AboutPillar {
  const AboutPillar({
    required this.title,
    required this.description,
    required this.icon,
  });

  final String title;
  final String description;
  final IconData icon;
}
