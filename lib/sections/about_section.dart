import 'package:material_ui/material_ui.dart';

import '../core/theme/app_colors.dart';
import '../core/theme/app_text_styles.dart';
import '../data/portfolio_data.dart';
import '../models/about_pillar.dart';
import '../widgets/hover_card.dart';
import '../widgets/icon_tile.dart';
import '../widgets/reveal.dart';
import '../widgets/section_header.dart';
import '../widgets/section_shell.dart';
import '../widgets/tech_chip.dart';

/// About Me: professional summary + pillar cards.
class AboutSection extends StatelessWidget {
  const AboutSection({super.key});

  @override
  Widget build(BuildContext context) {
    final double width = MediaQuery.sizeOf(context).width;
    final bool stack = width < 980;
    final bool mobile = width < 640;

    final Widget left = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        for (int i = 0; i < PortfolioData.aboutParagraphs.length; i++)
          Padding(
            padding: EdgeInsets.only(
              bottom: i == PortfolioData.aboutParagraphs.length - 1 ? 0 : 16,
            ),
            child: Reveal(
              delay: Duration(milliseconds: 60 + i * 80),
              child: Text(
                PortfolioData.aboutParagraphs[i],
                style: context.texts.body.copyWith(
                  fontSize: 15.5,
                  height: 1.78,
                ),
              ),
            ),
          ),
        const SizedBox(height: 26),
        Reveal(
          delay: Duration(milliseconds: 300),
          child: Container(
            width: double.infinity,
            padding: EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: context.palette.surface.withValues(alpha: 0.55),
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: context.palette.border),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                Row(
                  children: <Widget>[
                    Icon(
                      Icons.track_changes_rounded,
                      size: 18,
                      color: context.palette.electricBlueLight,
                    ),
                    const SizedBox(width: 10),
                    Text('Professional Focus', style: context.texts.label),
                  ],
                ),
                const SizedBox(height: 14),
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: <Widget>[
                    for (final String area in PortfolioData.focusAreas)
                      TechChip(label: area, dotColor: context.palette.cyan),
                  ],
                ),
              ],
            ),
          ),
        ),
      ],
    );

    final Widget right = Column(
      children: <Widget>[
        for (int i = 0; i < PortfolioData.aboutPillars.length; i++)
          Padding(
            padding: EdgeInsets.only(
              bottom: i == PortfolioData.aboutPillars.length - 1 ? 0 : 14,
            ),
            child: Reveal(
              delay: Duration(milliseconds: 100 + i * 70),
              child: _PillarCard(pillar: PortfolioData.aboutPillars[i]),
            ),
          ),
      ],
    );

    return SectionShell(
      alt: true,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          const Reveal(
            child: SectionHeader(
              eyebrow: 'About Me',
              title: 'An aspiring engineer with a practical mindset',
              subtitle:
                  'Technical studies, hands-on training, and real-world work '
                  'experience — brought together with curiosity and discipline.',
            ),
          ),
          SizedBox(height: mobile ? 36 : 48),
          if (stack) ...<Widget>[
            left,
            const SizedBox(height: 36),
            right,
          ] else
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                Expanded(flex: 11, child: left),
                const SizedBox(width: 48),
                Expanded(flex: 12, child: right),
              ],
            ),
        ],
      ),
    );
  }
}

class _PillarCard extends StatelessWidget {
  const _PillarCard({required this.pillar});

  final AboutPillar pillar;

  @override
  Widget build(BuildContext context) {
    return HoverCard(
      padding: EdgeInsets.all(18),
      radius: 16,
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          IconTile(icon: pillar.icon, size: 44),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                Text(
                  pillar.title,
                  style: context.texts.h3.copyWith(fontSize: 16.5),
                ),
                const SizedBox(height: 5),
                Text(
                  pillar.description,
                  style: context.texts.small.copyWith(
                    fontSize: 13.5,
                    height: 1.6,
                    color: context.palette.textSecondary,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
