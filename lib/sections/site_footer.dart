import 'package:material_ui/material_ui.dart';

import '../core/responsive/breakpoints.dart';
import '../core/theme/app_colors.dart';
import '../core/theme/app_text_styles.dart';
import '../core/utils/link_launcher.dart';
import '../data/portfolio_data.dart';
import '../models/nav_item.dart';
import '../models/social_link.dart';
import '../widgets/brand_mark.dart';
import '../widgets/social_icon_button.dart';

/// Footer: name, title, quick links, social icons, copyright, back-to-top.
class SiteFooter extends StatelessWidget {
  const SiteFooter({
    super.key,
    required this.onNavigate,
    required this.onBackToTop,
  });

  final ValueChanged<String> onNavigate;
  final VoidCallback onBackToTop;

  @override
  Widget build(BuildContext context) {
    final double width = MediaQuery.sizeOf(context).width;
    final bool mobile = width < Breakpoints.mobile;
    final bool stack = width < 860;
    final double horizontal = mobile ? 20 : (width < Breakpoints.tablet ? 32 : 48);

    final Widget brand = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        BrandMark(onTap: () => onNavigate('home')),
        const SizedBox(height: 16),
        Text(
          PortfolioData.role,
          style: context.texts.small.copyWith(
            color: context.palette.textSecondary,
            fontWeight: FontWeight.w500,
            fontSize: 13.5,
            height: 1.5,
          ),
        ),
        const SizedBox(height: 6),
        Text(
          '${PortfolioData.institution} · ${PortfolioData.location}',
          style: context.texts.small.copyWith(
            color: context.palette.textMuted,
            fontSize: 12.5,
            height: 1.6,
          ),
        ),
        const SizedBox(height: 12),
        Row(
          mainAxisSize: MainAxisSize.min,
          children: <Widget>[
            Container(
              width: 7,
              height: 7,
              decoration: BoxDecoration(
                color: context.palette.success,
                shape: BoxShape.circle,
              ),
            ),
            const SizedBox(width: 8),
            Flexible(
              child: Text(
                PortfolioData.availability,
                style: context.texts.small.copyWith(
                  color: context.palette.textSecondary,
                  fontSize: 12.5,
                ),
              ),
            ),
          ],
        ),
      ],
    );

    final Widget links = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        Text(
          'QUICK LINKS',
          style: context.texts.eyebrow.copyWith(
            fontSize: 11,
            letterSpacing: 1.8,
            color: context.palette.textMuted,
          ),
        ),
        const SizedBox(height: 10),
        Wrap(
          spacing: 6,
          runSpacing: 0,
          children: <Widget>[
            for (final NavItem item in PortfolioData.navItems)
              HoverTextLink(
                label: item.label,
                onTap: () => onNavigate(item.id),
              ),
          ],
        ),
      ],
    );

    final Widget connect = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        Text(
          'CONNECT',
          style: context.texts.eyebrow.copyWith(
            fontSize: 11,
            letterSpacing: 1.8,
            color: context.palette.textMuted,
          ),
        ),
        const SizedBox(height: 14),
        Row(
          mainAxisSize: MainAxisSize.min,
          children: <Widget>[
            for (final SocialLink link in PortfolioData.socialLinks)
              Padding(
                padding: EdgeInsets.only(right: 10),
                child: SocialIconButton(
                  icon: link.icon,
                  tooltip: link.label,
                  onPressed: () => LinkLauncher.open(context, link.url),
                ),
              ),
          ],
        ),
      ],
    );

    final Widget copyright = Text(
      '© ${DateTime.now().year} ${PortfolioData.name}. All rights reserved.',
      style: context.texts.small.copyWith(
        color: context.palette.textMuted,
        fontSize: 12.5,
      ),
    );

    final Widget backToTop = TextButton.icon(
      onPressed: onBackToTop,
      icon: Icon(Icons.arrow_upward_rounded, size: 16),
      label: Text('Back to top'),
      style: TextButton.styleFrom(
        foregroundColor: context.palette.electricBlueLight,
        backgroundColor: context.palette.surface.withValues(alpha: 0.6),
        textStyle: context.texts.button.copyWith(fontSize: 13),
        padding: EdgeInsets.symmetric(horizontal: 14, vertical: 10),
        minimumSize: Size(0, 40),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(10),
          side: BorderSide(color: context.palette.borderStrong),
        ),
        surfaceTintColor: Colors.transparent,
      ),
    );

    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: context.palette.background,
        border: Border(
          top: BorderSide(color: context.palette.border.withValues(alpha: 0.7)),
        ),
      ),
      padding: EdgeInsets.fromLTRB(
        horizontal,
        mobile ? 44 : 56,
        horizontal,
        mobile ? 28 : 36,
      ),
      child: Center(
        child: ConstrainedBox(
          constraints: BoxConstraints(maxWidth: 1160),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              if (stack) ...<Widget>[
                brand,
                const SizedBox(height: 30),
                links,
                const SizedBox(height: 26),
                connect,
              ] else
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: <Widget>[
                    Expanded(flex: 5, child: brand),
                    const SizedBox(width: 32),
                    Expanded(flex: 4, child: links),
                    const SizedBox(width: 32),
                    connect,
                  ],
                ),
              const SizedBox(height: 34),
              Divider(
                height: 1,
                color: context.palette.border.withValues(alpha: 0.7),
              ),
              const SizedBox(height: 18),
              if (mobile) ...<Widget>[
                copyright,
                const SizedBox(height: 10),
                backToTop,
              ] else
                Row(
                  children: <Widget>[
                    Expanded(child: copyright),
                    backToTop,
                  ],
                ),
            ],
          ),
        ),
      ),
    );
  }
}
