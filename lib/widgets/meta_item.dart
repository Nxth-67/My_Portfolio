import 'package:material_ui/material_ui.dart';

import '../core/theme/app_colors.dart';
import '../core/theme/app_text_styles.dart';

/// Small inline icon + text pair used for dates, locations, and institutions.
class MetaItem extends StatelessWidget {
  const MetaItem({
    super.key,
    required this.icon,
    required this.text,
    this.iconColor,
    this.textStyle,
  });

  final IconData icon;
  final String text;
  final Color? iconColor;
  final TextStyle? textStyle;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        Padding(
          padding: EdgeInsets.only(top: 2),
          child: Icon(icon, size: 16, color: iconColor ?? context.palette.textMuted),
        ),
        const SizedBox(width: 7),
        Flexible(
          child: Text(
            text,
            style:
                textStyle ??
                context.texts.small.copyWith(color: context.palette.textSecondary),
          ),
        ),
      ],
    );
  }
}
