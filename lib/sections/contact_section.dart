import 'package:material_ui/material_ui.dart';

import '../core/theme/app_colors.dart';
import '../core/theme/app_text_styles.dart';
import '../core/utils/link_launcher.dart';
import '../data/portfolio_data.dart';
import '../models/social_link.dart';
import '../widgets/app_button.dart';
import '../widgets/hover_card.dart';
import '../widgets/icon_tile.dart';
import '../widgets/reveal.dart';
import '../widgets/section_header.dart';
import '../widgets/section_shell.dart';

/// Contact: call-to-action card + contact channel tiles.
class ContactSection extends StatelessWidget {
  const ContactSection({super.key, required this.onDownloadCv});

  final VoidCallback onDownloadCv;

  @override
  Widget build(BuildContext context) {
    final double width = MediaQuery.sizeOf(context).width;
    final bool mobile = width < 640;
    final bool stack = width < 980;

    final Widget cta = _ContactCta(onDownloadCv: onDownloadCv);

    return SectionShell(
      alt: true,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          const Reveal(
            child: SectionHeader(
              eyebrow: 'Contact',
              title: "Let's connect and build something meaningful",
              subtitle:
                  "I'm open to internship and entry-level opportunities in "
                  'telecommunications, networking, IT support, and AI '
                  'engineering — and always happy to learn from people in the '
                  'field.',
            ),
          ),
          SizedBox(height: mobile ? 36 : 48),
          if (stack) ...<Widget>[
            Reveal(
              delay: Duration(milliseconds: 80),
              child: _ContactCta(onDownloadCv: onDownloadCv),
            ),
            const SizedBox(height: 20),
            const Reveal(
              delay: Duration(milliseconds: 140),
              child: _ContactTiles(),
            ),
          ] else
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                Expanded(
                  flex: 5,
                  child: Reveal(
                    delay: Duration(milliseconds: 80),
                    child: cta,
                  ),
                ),
                const SizedBox(width: 24),
                const Expanded(
                  flex: 6,
                  child: Reveal(
                    delay: Duration(milliseconds: 140),
                    child: _ContactTiles(),
                  ),
                ),
              ],
            ),
        ],
      ),
    );
  }
}

class _ContactCta extends StatelessWidget {
  const _ContactCta({required this.onDownloadCv});

  final VoidCallback onDownloadCv;

  @override
  Widget build(BuildContext context) {
    final bool mobile = MediaQuery.sizeOf(context).width < 640;

    return HoverCard(
      padding: EdgeInsets.all(mobile ? 24 : 30),
      radius: 22,
      gradient: context.palette.ctaGradient,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          const IconTile(icon: Icons.mail_outline_rounded, size: 54, radius: 15),
          const SizedBox(height: 22),
          Text(
            'Have an opportunity in mind?',
            style: context.texts.h2.copyWith(fontSize: mobile ? 22 : 25),
          ),
          const SizedBox(height: 12),
          Text(
            "Whether it's an internship, an entry-level role, or a conversation "
            'about networking and technology, I would be glad to hear from you.',
            style: context.texts.body.copyWith(fontSize: 15, height: 1.72),
          ),
          const SizedBox(height: 24),
          Wrap(
            spacing: 12,
            runSpacing: 12,
            children: <Widget>[
              AppButton(
                label: 'Email Me',
                icon: Icons.alternate_email_rounded,
                onPressed: () =>
                    LinkLauncher.open(context, 'mailto:${PortfolioData.email}'),
              ),
              AppButton(
                label: 'Download CV',
                icon: Icons.download_rounded,
                variant: AppButtonVariant.outline,
                onPressed: onDownloadCv,
              ),
            ],
          ),
          const SizedBox(height: 22),
          Text(
            PortfolioData.availability,
            style: context.texts.small.copyWith(
              color: context.palette.textMuted,
              fontSize: 12.5,
            ),
          ),
        ],
      ),
    );
  }
}

class _ContactTiles extends StatelessWidget {
  const _ContactTiles();

  @override
  Widget build(BuildContext context) {
    return Column(
      children: <Widget>[
        for (final SocialLink link in PortfolioData.socialLinks)
          Padding(
            padding: EdgeInsets.only(bottom: 12),
            child: _ContactTile(
              icon: link.icon,
              label: link.label,
              value: link.value,
              onTap: () => LinkLauncher.open(context, link.url),
            ),
          ),
        const _ContactTile(
          icon: Icons.location_on_outlined,
          label: 'Location',
          value: PortfolioData.location,
        ),
      ],
    );
  }
}

class _ContactTile extends StatelessWidget {
  const _ContactTile({
    required this.icon,
    required this.label,
    required this.value,
    this.onTap,
  });

  final IconData icon;
  final String label;
  final String value;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final bool clickable = onTap != null;

    return HoverCard(
      padding: EdgeInsets.symmetric(horizontal: 18, vertical: 15),
      radius: 16,
      onTap: onTap,
      child: Row(
        children: <Widget>[
          IconTile(icon: icon, size: 42, radius: 12),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                Text(
                  label.toUpperCase(),
                  style: context.texts.eyebrow.copyWith(
                    fontSize: 10.5,
                    letterSpacing: 1.6,
                    color: context.palette.textMuted,
                  ),
                ),
                const SizedBox(height: 5),
                Text(
                  value,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: context.texts.bodyStrong.copyWith(fontSize: 14.5),
                ),
              ],
            ),
          ),
          if (clickable) ...<Widget>[
            const SizedBox(width: 10),
            Icon(
              Icons.arrow_outward_rounded,
              size: 18,
              color: context.palette.electricBlueLight,
            ),
          ],
        ],
      ),
    );
  }
}
