import 'package:material_ui/material_ui.dart';

/// A contact channel or social profile link.
class SocialLink {
  const SocialLink({
    required this.label,
    required this.value,
    required this.url,
    required this.icon,
  });

  final String label;

  /// Human-readable value shown on the card, e.g. "github.com/yourusername".
  final String value;

  /// Target URL (may be a `mailto:` link).
  final String url;
  final IconData icon;
}
