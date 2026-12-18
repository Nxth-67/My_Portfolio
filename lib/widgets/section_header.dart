import 'package:material_ui/material_ui.dart';

import '../core/responsive/breakpoints.dart';
import '../core/theme/app_colors.dart';
import '../core/theme/app_text_styles.dart';

/// Eyebrow + title + optional subtitle used at the top of every section.
class SectionHeader extends StatelessWidget {
  const SectionHeader({
    super.key,
    required this.eyebrow,
    required this.title,
    this.subtitle,
  });

  final String eyebrow;
  final String title;
  final String? subtitle;

  @override
  Widget build(BuildContext context) {
    final double width = MediaQuery.sizeOf(context).width;
    final bool mobile = width < Breakpoints.mobile;
    final bool tablet = width < Breakpoints.tablet;

    final double titleSize = mobile ? 28 : (tablet ? 34 : 40);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        Row(
          mainAxisSize: MainAxisSize.min,
          children: <Widget>[
            Container(
              width: 26,
              height: 2,
              decoration: BoxDecoration(color: context.palette.electricBlue),
            ),
            const SizedBox(width: 10),
            Flexible(
              child: Text(
                eyebrow.toUpperCase(),
                style: context.texts.eyebrow,
              ),
            ),
          ],
        ),
        const SizedBox(height: 14),
        Text(
          title,
          style: context.texts.h1.copyWith(
            fontSize: titleSize,
            height: 1.12,
          ),
        ),
        if (subtitle != null) ...<Widget>[
          const SizedBox(height: 12),
          ConstrainedBox(
            constraints: BoxConstraints(maxWidth: 680),
            child: Text(
              subtitle!,
              style: context.texts.subtitle.copyWith(
                fontSize: mobile ? 15 : 16.5,
              ),
            ),
          ),
        ],
      ],
    );
  }
}
