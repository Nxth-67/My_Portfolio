import 'package:material_ui/material_ui.dart';

import '../core/theme/app_colors.dart';
import '../core/theme/app_text_styles.dart';
import '../core/theme/theme_controller.dart';

/// Order in which theme options are shown to visitors.
const List<ThemeMode> kThemeModes = <ThemeMode>[
  ThemeMode.light,
  ThemeMode.dark,
  ThemeMode.system,
];

/// Compact icon button for the top navigation bar. Opens a small menu with
/// Light, Dark, and System (follow device) options.
class ThemeModeButton extends StatefulWidget {
  const ThemeModeButton({super.key});

  @override
  State<ThemeModeButton> createState() => _ThemeModeButtonState();
}

class _ThemeModeButtonState extends State<ThemeModeButton> {
  bool _hovered = false;

  @override
  Widget build(BuildContext context) {
    final ThemeController controller = ThemeScope.of(context);
    final ThemeMode current = controller.mode;

    return PopupMenuButton<ThemeMode>(
      tooltip: 'Appearance: ${themeModeLabel(current)}',
      position: PopupMenuPosition.under,
      offset: const Offset(0, 8),
      color: context.palette.surface,
      surfaceTintColor: Colors.transparent,
      constraints: const BoxConstraints(minWidth: 190),
      onSelected: controller.setMode,
      itemBuilder: (BuildContext menuContext) {
        return <PopupMenuEntry<ThemeMode>>[
          for (final ThemeMode mode in kThemeModes)
            PopupMenuItem<ThemeMode>(
              value: mode,
              height: 44,
              padding: const EdgeInsets.symmetric(horizontal: 12),
              child: _MenuRow(mode: mode, selected: mode == current),
            ),
        ];
      },
      child: MouseRegion(
        cursor: SystemMouseCursors.click,
        onEnter: (_) => setState(() => _hovered = true),
        onExit: (_) => setState(() => _hovered = false),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 160),
          width: 42,
          height: 42,
          decoration: BoxDecoration(
            color: _hovered
                ? context.palette.surfaceHigh
                : context.palette.surface.withValues(alpha: 0.7),
            borderRadius: BorderRadius.circular(12),
            border: Border.all(
              color: _hovered
                  ? context.palette.electricBlueLight
                  : context.palette.border,
            ),
          ),
          alignment: Alignment.center,
          child: Icon(
            themeModeIcon(current),
            size: 21,
            color: _hovered
                ? context.palette.textPrimary
                : context.palette.textSecondary,
          ),
        ),
      ),
    );
  }
}

class _MenuRow extends StatelessWidget {
  const _MenuRow({required this.mode, required this.selected});

  final ThemeMode mode;
  final bool selected;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: <Widget>[
        Icon(
          themeModeIcon(mode),
          size: 18,
          color: selected
              ? context.palette.electricBlueLight
              : context.palette.textSecondary,
        ),
        const SizedBox(width: 10),
        Expanded(
          child: Text(
            themeModeLabel(mode),
            style: context.texts.bodyStrong.copyWith(
              fontSize: 14,
              fontWeight: selected ? FontWeight.w600 : FontWeight.w500,
              color: selected
                  ? context.palette.textPrimary
                  : context.palette.textSecondary,
            ),
          ),
        ),
        if (selected)
          Icon(
            Icons.check_rounded,
            size: 18,
            color: context.palette.electricBlueLight,
          ),
      ],
    );
  }
}

/// Labeled three-option control used inside the mobile/tablet drawer.
class ThemeModeSelector extends StatelessWidget {
  const ThemeModeSelector({super.key});

  @override
  Widget build(BuildContext context) {
    final ThemeController controller = ThemeScope.of(context);
    final ThemeMode current = controller.mode;

    return Container(
      padding: const EdgeInsets.all(4),
      decoration: BoxDecoration(
        color: context.palette.surface.withValues(alpha: 0.6),
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: context.palette.border),
      ),
      child: Row(
        children: <Widget>[
          for (final ThemeMode mode in kThemeModes)
            Expanded(
              child: _Segment(
                mode: mode,
                selected: mode == current,
                onTap: () => controller.setMode(mode),
              ),
            ),
        ],
      ),
    );
  }
}

class _Segment extends StatefulWidget {
  const _Segment({
    required this.mode,
    required this.selected,
    required this.onTap,
  });

  final ThemeMode mode;
  final bool selected;
  final VoidCallback onTap;

  @override
  State<_Segment> createState() => _SegmentState();
}

class _SegmentState extends State<_Segment> {
  bool _hovered = false;

  @override
  Widget build(BuildContext context) {
    final bool selected = widget.selected;
    final Color foreground = selected
        ? context.palette.textPrimary
        : context.palette.textSecondary;

    return Semantics(
      button: true,
      selected: selected,
      label: '${themeModeLabel(widget.mode)} theme',
      child: MouseRegion(
        cursor: SystemMouseCursors.click,
        onEnter: (_) => setState(() => _hovered = true),
        onExit: (_) => setState(() => _hovered = false),
        child: GestureDetector(
          behavior: HitTestBehavior.opaque,
          onTap: widget.onTap,
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 160),
            padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 9),
            decoration: BoxDecoration(
              color: selected
                  ? context.palette.electricBlue.withValues(alpha: 0.16)
                  : (_hovered
                        ? context.palette.electricBlue.withValues(alpha: 0.07)
                        : Colors.transparent),
              borderRadius: BorderRadius.circular(10),
              border: Border.all(
                color: selected
                    ? context.palette.electricBlue.withValues(alpha: 0.40)
                    : Colors.transparent,
              ),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: <Widget>[
                Icon(
                  themeModeIcon(widget.mode),
                  size: 16,
                  color: selected
                      ? context.palette.electricBlueLight
                      : context.palette.textMuted,
                ),
                const SizedBox(width: 5),
                Flexible(
                  child: Text(
                    themeModeLabel(widget.mode),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: context.texts.label.copyWith(
                      fontSize: 12.5,
                      fontWeight: selected ? FontWeight.w600 : FontWeight.w500,
                      color: foreground,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
