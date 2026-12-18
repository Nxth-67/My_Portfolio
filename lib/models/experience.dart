import 'package:material_ui/material_ui.dart';

/// A professional experience entry rendered as a timeline card.
class Experience {
  const Experience({
    required this.company,
    required this.role,
    required this.type,
    required this.duration,
    required this.period,
    required this.description,
    required this.highlights,
    required this.tags,
    required this.icon,
    this.milestone,
  });

  final String company;
  final String role;

  /// For example "Internship" or "Retail & Customer Service".
  final String type;

  /// For example "3 Months".
  final String duration;

  /// Editable date placeholder, for example "[2025]".
  final String period;

  final String description;
  final List<String> highlights;
  final List<String> tags;
  final IconData icon;

  /// Optional positive milestone, e.g. passing a probation period.
  final String? milestone;
}
