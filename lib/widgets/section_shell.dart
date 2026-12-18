import 'package:material_ui/material_ui.dart';

import '../core/responsive/breakpoints.dart';
import '../core/theme/app_colors.dart';

/// Consistent horizontal centring, max width, and vertical rhythm for sections.
class SectionShell extends StatelessWidget {
  const SectionShell({
    super.key,
    required this.child,
    this.alt = false,
    this.topPadding,
    this.bottomPadding,
  });

  final Widget child;

  /// Uses the slightly lighter alternate background to separate sections.
  final bool alt;
  final double? topPadding;
  final double? bottomPadding;

  @override
  Widget build(BuildContext context) {
    final double width = MediaQuery.sizeOf(context).width;
    final bool mobile = width < Breakpoints.mobile;
    final bool tablet = width < Breakpoints.tablet;

    final double horizontal = mobile ? 20 : (tablet ? 32 : 48);
    final double vertical = topPadding ?? (mobile ? 64 : (tablet ? 80 : 96));

    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: alt ? context.palette.backgroundAlt : context.palette.background,
        border: Border(
          top: BorderSide(color: context.palette.border.withValues(alpha: 0.45)),
        ),
      ),
      child: Padding(
        padding: EdgeInsets.symmetric(
          horizontal: horizontal,
          vertical: vertical,
        ),
        child: Center(
          child: ConstrainedBox(
            constraints: BoxConstraints(maxWidth: 1160),
            child: child,
          ),
        ),
      ),
    );
  }
}
