import 'package:material_ui/material_ui.dart';

/// A group of related technical skills (no percentage bars by design).
class SkillCategory {
  const SkillCategory({
    required this.title,
    required this.icon,
    required this.skills,
  });

  final String title;
  final IconData icon;
  final List<String> skills;
}
