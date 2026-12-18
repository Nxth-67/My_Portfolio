import 'package:material_ui/material_ui.dart';

import '../core/theme/app_colors.dart';
import '../core/theme/app_text_styles.dart';

enum AppButtonVariant { primary, outline, ghost }

/// Consistent button with a subtle hover lift and clear focus/disabled states.
class AppButton extends StatefulWidget {
  const AppButton({
    super.key,
    required this.label,
    this.onPressed,
    this.icon,
    this.trailingIcon,
    this.variant = AppButtonVariant.primary,
    this.fullWidth = false,
    this.compact = false,
  });

  final String label;
  final VoidCallback? onPressed;
  final IconData? icon;
  final IconData? trailingIcon;
  final AppButtonVariant variant;
  final bool fullWidth;
  final bool compact;

  @override
  State<AppButton> createState() => _AppButtonState();
}

class _AppButtonState extends State<AppButton> {
  bool _hovered = false;

  @override
  Widget build(BuildContext context) {
    final bool enabled = widget.onPressed != null;
    final Color foreground = switch (widget.variant) {
      AppButtonVariant.primary => Colors.white,
      AppButtonVariant.outline => context.palette.textPrimary,
      AppButtonVariant.ghost => context.palette.electricBlueLight,
    };

    final double fontSize = widget.compact ? 13 : 14.5;
    final double iconSize = widget.compact ? 16 : 18;
    final EdgeInsets padding = EdgeInsets.symmetric(
      horizontal: widget.compact ? 14 : 22,
      vertical: widget.compact ? 9 : 13,
    );
    final BorderRadius radius = BorderRadius.circular(12);
    final double minHeight = widget.compact ? 38 : 48;

    final Widget content = Row(
      mainAxisSize: widget.fullWidth ? MainAxisSize.max : MainAxisSize.min,
      mainAxisAlignment: MainAxisAlignment.center,
      children: <Widget>[
        if (widget.icon != null) ...<Widget>[
          Icon(
            widget.icon,
            size: iconSize,
            color: enabled ? foreground : context.palette.textMuted,
          ),
          const SizedBox(width: 8),
        ],
        Flexible(
          child: Text(
            widget.label,
            style: context.texts.button.copyWith(
              fontSize: fontSize,
              color: enabled ? foreground : context.palette.textMuted,
            ),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
        ),
        if (widget.trailingIcon != null) ...<Widget>[
          const SizedBox(width: 8),
          Icon(
            widget.trailingIcon,
            size: iconSize,
            color: enabled ? foreground : context.palette.textMuted,
          ),
        ],
      ],
    );

    final bool hover = _hovered && enabled;
    final Widget button;

    switch (widget.variant) {
      case AppButtonVariant.primary:
        button = FilledButton(
          onPressed: widget.onPressed,
          style: FilledButton.styleFrom(
            backgroundColor: hover
                ? context.palette.electricBlueLight
                : context.palette.electricBlue,
            foregroundColor: Colors.white,
            disabledBackgroundColor: context.palette.surfaceHigh,
            disabledForegroundColor: context.palette.textMuted,
            padding: padding,
            minimumSize: Size(0, minHeight),
            shape: RoundedRectangleBorder(borderRadius: radius),
            elevation: hover ? 8 : 0,
            shadowColor: context.palette.electricBlue.withValues(alpha: 0.6),
            surfaceTintColor: Colors.transparent,
          ),
          child: content,
        );
      case AppButtonVariant.outline:
        button = OutlinedButton(
          onPressed: widget.onPressed,
          style: OutlinedButton.styleFrom(
            foregroundColor: context.palette.textPrimary,
            backgroundColor: hover
                ? context.palette.electricBlue.withValues(alpha: 0.10)
                : Colors.transparent,
            disabledForegroundColor: context.palette.textMuted,
            padding: padding,
            minimumSize: Size(0, minHeight),
            shape: RoundedRectangleBorder(borderRadius: radius),
            side: BorderSide(
              color: hover ? context.palette.electricBlueLight : context.palette.borderStrong,
              width: 1.2,
            ),
            surfaceTintColor: Colors.transparent,
          ),
          child: content,
        );
      case AppButtonVariant.ghost:
        button = TextButton(
          onPressed: widget.onPressed,
          style: TextButton.styleFrom(
            foregroundColor: context.palette.electricBlueLight,
            backgroundColor: hover
                ? context.palette.electricBlue.withValues(alpha: 0.10)
                : Colors.transparent,
            disabledForegroundColor: context.palette.textMuted,
            padding: padding,
            minimumSize: Size(0, minHeight),
            shape: RoundedRectangleBorder(borderRadius: radius),
            surfaceTintColor: Colors.transparent,
          ),
          child: content,
        );
    }

    return MouseRegion(
      cursor: enabled ? SystemMouseCursors.click : SystemMouseCursors.basic,
      onEnter: (_) => setState(() => _hovered = true),
      onExit: (_) => setState(() => _hovered = false),
      child: AnimatedScale(
        scale: hover ? 1.02 : 1.0,
        duration: Duration(milliseconds: 160),
        curve: Curves.easeOut,
        child: button,
      ),
    );
  }
}
