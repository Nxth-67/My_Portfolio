import 'package:material_ui/material_ui.dart';

import '../core/theme/app_colors.dart';
import '../core/theme/app_text_styles.dart';

/// Circular icon button with a hover state, used for social links.
class SocialIconButton extends StatefulWidget {
  const SocialIconButton({
    super.key,
    required this.icon,
    required this.tooltip,
    required this.onPressed,
    this.size = 42,
  });

  final IconData icon;
  final String tooltip;
  final VoidCallback onPressed;
  final double size;

  @override
  State<SocialIconButton> createState() => _SocialIconButtonState();
}

class _SocialIconButtonState extends State<SocialIconButton> {
  bool _hovered = false;

  @override
  Widget build(BuildContext context) {
    return Tooltip(
      message: widget.tooltip,
      child: MouseRegion(
        cursor: SystemMouseCursors.click,
        onEnter: (_) => setState(() => _hovered = true),
        onExit: (_) => setState(() => _hovered = false),
        child: Semantics(
          button: true,
          label: widget.tooltip,
          child: GestureDetector(
            behavior: HitTestBehavior.opaque,
            onTap: widget.onPressed,
            child: AnimatedContainer(
              duration: Duration(milliseconds: 160),
              width: widget.size,
              height: widget.size,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: _hovered
                    ? context.palette.electricBlue.withValues(alpha: 0.18)
                    : context.palette.surface,
                border: Border.all(
                  color: _hovered
                      ? context.palette.electricBlueLight
                      : context.palette.border,
                ),
              ),
              alignment: Alignment.center,
              child: Icon(
                widget.icon,
                size: widget.size * 0.44,
                color: _hovered
                    ? context.palette.electricBlueLight
                    : context.palette.textSecondary,
              ),
            ),
          ),
        ),
      ),
    );
  }
}

/// Small text link with a hover colour change (used in the footer).
class HoverTextLink extends StatefulWidget {
  const HoverTextLink({
    super.key,
    required this.label,
    required this.onTap,
    this.style,
  });

  final String label;
  final VoidCallback onTap;
  final TextStyle? style;

  @override
  State<HoverTextLink> createState() => _HoverTextLinkState();
}

class _HoverTextLinkState extends State<HoverTextLink> {
  bool _hovered = false;

  @override
  Widget build(BuildContext context) {
    final TextStyle base =
        widget.style ??
        context.texts.small.copyWith(
          fontSize: 13.5,
          color: context.palette.textSecondary,
        );

    return MouseRegion(
      cursor: SystemMouseCursors.click,
      onEnter: (_) => setState(() => _hovered = true),
      onExit: (_) => setState(() => _hovered = false),
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: widget.onTap,
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 4, vertical: 6),
          child: Text(
            widget.label,
            style: base.copyWith(
              color: _hovered
                  ? context.palette.electricBlueLight
                  : (widget.style?.color ?? context.palette.textSecondary),
            ),
          ),
        ),
      ),
    );
  }
}
