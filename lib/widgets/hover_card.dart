import 'package:material_ui/material_ui.dart';

import '../core/theme/app_colors.dart';

/// Card surface with a subtle lift, brighter border, and soft glow on hover.
class HoverCard extends StatefulWidget {
  const HoverCard({
    super.key,
    required this.child,
    this.padding = const EdgeInsets.all(24),
    this.radius = 20,
    this.onTap,
    this.lift = true,
    this.glow = true,
    this.gradient,
  });

  final Widget child;
  final EdgeInsetsGeometry padding;
  final double radius;

  /// Makes the card interactive (click cursor + tap handling).
  final VoidCallback? onTap;
  final bool lift;
  final bool glow;
  final Gradient? gradient;

  @override
  State<HoverCard> createState() => _HoverCardState();
}

class _HoverCardState extends State<HoverCard> {
  bool _hovered = false;

  @override
  Widget build(BuildContext context) {
    final bool clickable = widget.onTap != null;
    final bool hovered = _hovered;

    Widget card = MouseRegion(
      cursor: clickable ? SystemMouseCursors.click : SystemMouseCursors.basic,
      onEnter: (_) => setState(() => _hovered = true),
      onExit: (_) => setState(() => _hovered = false),
      child: AnimatedContainer(
        duration: Duration(milliseconds: 180),
        curve: Curves.easeOut,
        transform: widget.lift && hovered
            ? Matrix4.translationValues(0, -4, 0)
            : Matrix4.identity(),
        transformAlignment: Alignment.center,
        padding: widget.padding,
        decoration: BoxDecoration(
          gradient: widget.gradient ?? context.palette.cardGradient,
          borderRadius: BorderRadius.circular(widget.radius),
          border: Border.all(
            color: hovered
                ? context.palette.electricBlue.withValues(alpha: 0.55)
                : context.palette.border,
          ),
          boxShadow: hovered && widget.glow
              ? <BoxShadow>[
                  ...context.palette.cardShadow,
                  BoxShadow(
                    color: context.palette.electricBlue.withValues(alpha: 0.16),
                    blurRadius: 30,
                    spreadRadius: -8,
                    offset: Offset(0, 14),
                  ),
                ]
              : context.palette.cardShadow,
        ),
        child: widget.child,
      ),
    );

    if (clickable) {
      card = Semantics(
        button: true,
        child: GestureDetector(
          behavior: HitTestBehavior.opaque,
          onTap: widget.onTap,
          child: card,
        ),
      );
    }

    return card;
  }
}
