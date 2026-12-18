import 'package:material_ui/material_ui.dart';

/// A completed training course shown under Training & Certifications.
class TrainingCourse {
  const TrainingCourse({
    required this.title,
    required this.description,
    required this.statusLabel,
    required this.icon,
    this.provider,
    this.certificateImageAsset,
  });

  final String title;
  final String description;

  /// For example "Completed" or "Completed & Graduated".
  final String statusLabel;
  final IconData icon;

  /// Optional institution name. Not shown until you add it.
  final String? provider;

  /// Optional image inside `assets/images/`. A "View Certificate" button
  /// appears only when a real certificate image is provided.
  final String? certificateImageAsset;
}
