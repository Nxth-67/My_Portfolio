import 'package:material_ui/material_ui.dart';

import '../core/theme/app_colors.dart';
import '../core/theme/app_text_styles.dart';
import '../data/portfolio_data.dart';

/// Brand mark: gradient square with the logo letter + full-name wordmark.
class BrandMark extends StatelessWidget {
  const BrandMark({
    super.key,
    this.onTap,
    this.size = 36,
    this.showWordmark = true,
  });

  final VoidCallback? onTap;
  final double size;
  final bool showWordmark;

  @override
  Widget build(BuildContext context) {
    final double screenWidth = MediaQuery.sizeOf(context).width;
    final bool compact = screenWidth < 640;
    final double wordmarkSize = compact ? 16 : 19;

    final Widget content = FittedBox(
      fit: BoxFit.scaleDown,
      alignment: Alignment.centerLeft,
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: <Widget>[
          Container(
            width: size,
            height: size,
            decoration: BoxDecoration(
              gradient: context.palette.accentGradient,
              borderRadius: BorderRadius.circular(size * 0.28),
              boxShadow: <BoxShadow>[
                BoxShadow(
                  color: context.palette.electricBlue.withValues(alpha: 0.35),
                  blurRadius: 14,
                  offset: Offset(0, 4),
                ),
              ],
            ),
            alignment: Alignment.center,
            child: Text(
              PortfolioData.logoLetter,
              style: TextStyle(
                fontFamily: AppTextStyles.displayFont,
                fontSize: size * 0.58,
                fontWeight: FontWeight.w700,
                color: context.palette.background,
                height: 1,
              ),
            ),
          ),
          if (showWordmark) ...<Widget>[
            SizedBox(width: compact ? 8 : 10),
            Text(
              PortfolioData.name,
              maxLines: 1,
              softWrap: false,
              style: TextStyle(
                fontFamily: AppTextStyles.displayFont,
                fontSize: wordmarkSize,
                fontWeight: FontWeight.w700,
                letterSpacing: compact ? 0.2 : 0.4,
                color: context.palette.textPrimary,
                height: 1,
              ),
            ),
          ],
        ],
      ),
    );

    if (onTap == null) return content;

    return MouseRegion(
      cursor: SystemMouseCursors.click,
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: onTap,
        child: content,
      ),
    );
  }
}
