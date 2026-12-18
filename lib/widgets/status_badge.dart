import 'package:material_ui/material_ui.dart';

import '../core/theme/app_colors.dart';
import '../core/theme/app_text_styles.dart';

/// Small pill label, e.g. "Currently Studying" or "Completed".
class StatusBadge extends StatelessWidget {
  const StatusBadge({
    super.key,
    required this.label,
    this.color,
    this.icon,
    this.dense = false,
    this.wrap = false,
  });

  final String label;

  /// Optional override; defaults to the active palette's accent colour.
  final Color? color;
  final IconData? icon;
  final bool dense;

  /// When true the label may wrap onto a second line instead of being
  /// truncated with an ellipsis (useful for long labels on small screens).
  final bool wrap;

  @override
  Widget build(BuildContext context) {
    final Color tint = color ?? context.palette.electricBlueLight;
    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: dense ? 9 : 11,
        vertical: dense ? 5 : 6,
      ),
      decoration: BoxDecoration(
        color: tint.withValues(alpha: 0.10),
        borderRadius: BorderRadius.circular(999),
        border: Border.all(color: tint.withValues(alpha: 0.32)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: <Widget>[
          if (icon != null) ...<Widget>[
            Icon(icon, size: dense ? 13 : 14, color: tint),
            const SizedBox(width: 6),
          ] else ...<Widget>[
            Container(
              width: 6,
              height: 6,
              decoration: BoxDecoration(color: tint, shape: BoxShape.circle),
            ),
            const SizedBox(width: 7),
          ],
          Flexible(
            child: Text(
              label,
              maxLines: wrap ? 2 : 1,
              softWrap: wrap,
              overflow: TextOverflow.ellipsis,
              style: context.texts.small.copyWith(
                fontSize: dense ? 11.5 : 12,
                fontWeight: FontWeight.w600,
                color: tint,
                height: 1.25,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
