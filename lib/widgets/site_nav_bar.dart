import 'package:flutter/foundation.dart' show ValueListenable;
import 'package:material_ui/material_ui.dart';

import '../core/responsive/breakpoints.dart';
import '../core/theme/app_colors.dart';
import '../core/theme/app_text_styles.dart';
import '../core/utils/link_launcher.dart';
import '../data/portfolio_data.dart';
import '../models/nav_item.dart';
import '../models/social_link.dart';
import 'app_button.dart';
import 'brand_mark.dart';
import 'social_icon_button.dart';
import 'theme_mode_switcher.dart';

/// Height of the fixed top navigation bar.
double kNavBarHeight = 72;

/// Fixed top navigation: full links on wide screens, compact + menu otherwise.
class SiteNavBar extends StatelessWidget {
  const SiteNavBar({
    super.key,
    required this.activeId,
    required this.onNavigate,
    required this.onDownloadCv,
    required this.scrollProgress,
  });

  final String activeId;
  final ValueChanged<String> onNavigate;
  final VoidCallback onDownloadCv;
  final ValueListenable<double> scrollProgress;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: kNavBarHeight,
      child: DecoratedBox(
        decoration: BoxDecoration(
          color: context.palette.background,
          border: Border(
            bottom: BorderSide(
              color: context.palette.border.withValues(alpha: 0.7),
            ),
          ),
        ),
        child: Column(
          children: <Widget>[
            Expanded(
              child: LayoutBuilder(
                builder: (BuildContext context, BoxConstraints constraints) {
                  final double width = constraints.maxWidth;
                  final bool showFullNav = width >= Breakpoints.wide;
                  final bool showCvButton = width >= 760;
                  final double sidePadding = width < Breakpoints.mobile
                      ? 20
                      : 32;

                  return Center(
                    child: Padding(
                      padding: EdgeInsets.symmetric(horizontal: sidePadding),
                      child: ConstrainedBox(
                        constraints: BoxConstraints(maxWidth: 1160),
                        child: Row(
                          children: <Widget>[
                            Expanded(
                              child: Align(
                                alignment: Alignment.centerLeft,
                                child: BrandMark(
                                  onTap: () => onNavigate('home'),
                                ),
                              ),
                            ),
                            if (showFullNav) ...<Widget>[
                              for (final NavItem item in PortfolioData.navItems)
                                _NavLink(
                                  item: item,
                                  active: item.id == activeId,
                                  onTap: () => onNavigate(item.id),
                                ),
                              const SizedBox(width: 10),
                              const ThemeModeButton(),
                              const SizedBox(width: 10),
                              AppButton(
                                label: 'Download CV',
                                icon: Icons.download_rounded,
                                compact: true,
                                onPressed: onDownloadCv,
                              ),
                            ] else ...<Widget>[
                              const ThemeModeButton(),
                              const SizedBox(width: 8),
                              if (showCvButton)
                                AppButton(
                                  label: 'Download CV',
                                  icon: Icons.download_rounded,
                                  compact: true,
                                  onPressed: onDownloadCv,
                                )
                              else
                                _MenuIconButton(
                                  icon: Icons.download_rounded,
                                  tooltip: 'Download CV',
                                  onTap: onDownloadCv,
                                ),
                              const SizedBox(width: 8),
                              Builder(
                                builder: (BuildContext ctx) => _MenuIconButton(
                                  icon: Icons.menu_rounded,
                                  tooltip: 'Open menu',
                                  onTap: () => Scaffold.of(ctx).openEndDrawer(),
                                ),
                              ),
                            ],
                          ],
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),
            // Thin reading-progress bar.
            SizedBox(
              height: 2,
              child: ValueListenableBuilder<double>(
                valueListenable: scrollProgress,
                builder: (BuildContext context, double value, Widget? _) {
                  return Align(
                    alignment: Alignment.centerLeft,
                    child: FractionallySizedBox(
                      widthFactor: value.clamp(0.0, 1.0),
                      child: DecoratedBox(
                        decoration: BoxDecoration(
                          gradient: context.palette.accentGradient,
                        ),
                        child: SizedBox.expand(),
                      ),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _NavLink extends StatefulWidget {
  const _NavLink({
    required this.item,
    required this.active,
    required this.onTap,
  });

  final NavItem item;
  final bool active;
  final VoidCallback onTap;

  @override
  State<_NavLink> createState() => _NavLinkState();
}

class _NavLinkState extends State<_NavLink> {
  bool _hovered = false;

  @override
  Widget build(BuildContext context) {
    final bool active = widget.active;
    final bool highlight = active || _hovered;

    return Semantics(
      button: true,
      selected: active,
      child: MouseRegion(
        cursor: SystemMouseCursors.click,
        onEnter: (_) => setState(() => _hovered = true),
        onExit: (_) => setState(() => _hovered = false),
        child: GestureDetector(
          behavior: HitTestBehavior.opaque,
          onTap: widget.onTap,
          child: AnimatedContainer(
            duration: Duration(milliseconds: 160),
            margin: EdgeInsets.symmetric(horizontal: 1),
            padding: EdgeInsets.symmetric(horizontal: 9, vertical: 9),
            decoration: BoxDecoration(
              color: active
                  ? context.palette.electricBlue.withValues(alpha: 0.14)
                  : (_hovered
                        ? context.palette.electricBlue.withValues(alpha: 0.08)
                        : Colors.transparent),
              borderRadius: BorderRadius.circular(9),
            ),
            child: Text(
              widget.item.shortLabel,
              maxLines: 1,
              style: context.texts.nav.copyWith(
                color: highlight
                    ? context.palette.textPrimary
                    : context.palette.textSecondary,
                fontWeight: active ? FontWeight.w600 : FontWeight.w500,
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _MenuIconButton extends StatefulWidget {
  const _MenuIconButton({
    required this.icon,
    required this.tooltip,
    required this.onTap,
  });

  final IconData icon;
  final String tooltip;
  final VoidCallback onTap;

  @override
  State<_MenuIconButton> createState() => _MenuIconButtonState();
}

class _MenuIconButtonState extends State<_MenuIconButton> {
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
            onTap: widget.onTap,
            child: AnimatedContainer(
              duration: Duration(milliseconds: 160),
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
                widget.icon,
                size: 21,
                color: _hovered
                    ? context.palette.textPrimary
                    : context.palette.textSecondary,
              ),
            ),
          ),
        ),
      ),
    );
  }
}

/// Slide-in navigation drawer used on mobile and tablet widths.
class SiteNavDrawer extends StatelessWidget {
  const SiteNavDrawer({
    super.key,
    required this.activeId,
    required this.onNavigate,
    required this.onDownloadCv,
  });

  final String activeId;
  final ValueChanged<String> onNavigate;
  final VoidCallback onDownloadCv;

  @override
  Widget build(BuildContext context) {
    final double topInset = MediaQuery.paddingOf(context).top;

    return Column(
      children: <Widget>[
        SizedBox(height: topInset + 18),
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 20),
          child: Row(
            children: <Widget>[
              Expanded(
                child: Align(
                  alignment: Alignment.centerLeft,
                  child: BrandMark(
                    onTap: () {
                      Navigator.of(context).pop();
                      onNavigate('home');
                    },
                  ),
                ),
              ),
              _MenuIconButton(
                icon: Icons.close_rounded,
                tooltip: 'Close menu',
                onTap: () => Navigator.of(context).pop(),
              ),
            ],
          ),
        ),
        const SizedBox(height: 20),
        Expanded(
          child: SingleChildScrollView(
            padding: EdgeInsets.symmetric(horizontal: 14),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                for (int i = 0; i < PortfolioData.navItems.length; i++)
                  _DrawerLink(
                    item: PortfolioData.navItems[i],
                    index: i + 1,
                    active: PortfolioData.navItems[i].id == activeId,
                    onTap: () {
                      Navigator.of(context).pop();
                      onNavigate(PortfolioData.navItems[i].id);
                    },
                  ),
                const SizedBox(height: 14),
                const Divider(height: 1),
                const SizedBox(height: 18),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 14),
                  child: Row(
                    children: <Widget>[
                      Text(
                        'APPEARANCE',
                        style: context.texts.eyebrow.copyWith(
                          fontSize: 10.5,
                          letterSpacing: 1.6,
                          color: context.palette.textMuted,
                        ),
                      ),
                      const Spacer(),
                      Icon(
                        Icons.contrast_rounded,
                        size: 15,
                        color: context.palette.textMuted,
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 10),
                const Padding(
                  padding: EdgeInsets.symmetric(horizontal: 14),
                  child: ThemeModeSelector(),
                ),
                const SizedBox(height: 18),
              ],
            ),
          ),
        ),
        Padding(
          padding: EdgeInsets.fromLTRB(20, 10, 20, 22),
          child: Column(
            children: <Widget>[
              const Divider(height: 1),
              const SizedBox(height: 18),
              AppButton(
                label: 'Download CV',
                icon: Icons.download_rounded,
                fullWidth: true,
                onPressed: () {
                  Navigator.of(context).pop();
                  onDownloadCv();
                },
              ),
              const SizedBox(height: 16),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: <Widget>[
                  for (final SocialLink link in PortfolioData.socialLinks)
                    Padding(
                      padding: EdgeInsets.symmetric(horizontal: 6),
                      child: SocialIconButton(
                        icon: link.icon,
                        tooltip: link.label,
                        onPressed: () => LinkLauncher.open(context, link.url),
                      ),
                    ),
                ],
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _DrawerLink extends StatelessWidget {
  const _DrawerLink({
    required this.item,
    required this.index,
    required this.active,
    required this.onTap,
  });

  final NavItem item;
  final int index;
  final bool active;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(bottom: 4),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(12),
          hoverColor: context.palette.electricBlue.withValues(alpha: 0.08),
          highlightColor: context.palette.electricBlue.withValues(alpha: 0.10),
          splashColor: context.palette.electricBlue.withValues(alpha: 0.12),
          child: Container(
            padding: EdgeInsets.symmetric(horizontal: 14, vertical: 13),
            decoration: BoxDecoration(
              color: active
                  ? context.palette.electricBlue.withValues(alpha: 0.14)
                  : Colors.transparent,
              borderRadius: BorderRadius.circular(12),
              border: active
                  ? Border.all(
                      color: context.palette.electricBlue.withValues(
                        alpha: 0.35,
                      ),
                    )
                  : null,
            ),
            child: Row(
              children: <Widget>[
                Text(
                  index.toString().padLeft(2, '0'),
                  style: context.texts.small.copyWith(
                    fontSize: 11,
                    fontWeight: FontWeight.w600,
                    color: active
                        ? context.palette.electricBlueLight
                        : context.palette.textMuted,
                  ),
                ),
                const SizedBox(width: 14),
                Expanded(
                  child: Text(
                    item.label,
                    style: context.texts.nav.copyWith(
                      fontSize: 15,
                      color: active
                          ? context.palette.textPrimary
                          : context.palette.textSecondary,
                      fontWeight: active ? FontWeight.w600 : FontWeight.w500,
                    ),
                  ),
                ),
                if (active)
                  Icon(
                    Icons.arrow_forward_rounded,
                    size: 16,
                    color: context.palette.electricBlueLight,
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
