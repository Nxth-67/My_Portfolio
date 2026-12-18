import 'package:material_ui/material_ui.dart';

import '../core/theme/app_colors.dart';
import '../core/theme/app_text_styles.dart';
import '../data/portfolio_data.dart';
import '../models/experience.dart';
import '../widgets/hover_card.dart';
import '../widgets/meta_item.dart';
import '../widgets/reveal.dart';
import '../widgets/section_header.dart';
import '../widgets/section_shell.dart';
import '../widgets/status_badge.dart';
import '../widgets/tech_chip.dart';

/// Work Experience: a vertical timeline with professional experience cards.
class ExperienceSection extends StatelessWidget {
  const ExperienceSection({super.key});

  @override
  Widget build(BuildContext context) {
    final bool mobile = MediaQuery.sizeOf(context).width < 640;

    return SectionShell(
      alt: true,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          const Reveal(
            child: SectionHeader(
              eyebrow: 'Professional Experience',
              title: 'Work Experience',
              subtitle:
                  'A technical internship and customer-facing work — two '
                  'perspectives that strengthened both my engineering thinking '
                  'and my professional skills.',
            ),
          ),
          SizedBox(height: mobile ? 36 : 48),
          for (int i = 0; i < PortfolioData.experiences.length; i++)
            Reveal(
              delay: Duration(milliseconds: 90 + i * 120),
              child: _TimelineItem(
                experience: PortfolioData.experiences[i],
                isLast: i == PortfolioData.experiences.length - 1,
              ),
            ),
        ],
      ),
    );
  }
}

class _TimelineItem extends StatelessWidget {
  const _TimelineItem({required this.experience, required this.isLast});

  final Experience experience;
  final bool isLast;

  @override
  Widget build(BuildContext context) {
    final bool mobile = MediaQuery.sizeOf(context).width < 640;

    return IntrinsicHeight(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: <Widget>[
          // Timeline rail: node + connecting line.
          SizedBox(
            width: mobile ? 38 : 52,
            child: Column(
              children: <Widget>[
                Container(
                  width: mobile ? 34 : 40,
                  height: mobile ? 34 : 40,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: context.palette.surfaceHigh,
                    border: Border.all(
                      color: context.palette.electricBlue.withValues(alpha: 0.6),
                      width: 1.5,
                    ),
                    boxShadow: <BoxShadow>[
                      BoxShadow(
                        color: context.palette.electricBlue.withValues(alpha: 0.22),
                        blurRadius: 16,
                      ),
                    ],
                  ),
                  alignment: Alignment.center,
                  child: Icon(
                    experience.icon,
                    size: mobile ? 17 : 19,
                    color: context.palette.electricBlueLight,
                  ),
                ),
                if (!isLast)
                  Expanded(
                    child: Container(
                      width: 2,
                      margin: EdgeInsets.symmetric(vertical: 8),
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          begin: Alignment.topCenter,
                          end: Alignment.bottomCenter,
                          colors: <Color>[
                            context.palette.borderStrong,
                            context.palette.border.withValues(alpha: 0.15),
                          ],
                        ),
                      ),
                    ),
                  ),
              ],
            ),
          ),
          SizedBox(width: mobile ? 12 : 18),
          Expanded(
            child: Padding(
              padding: EdgeInsets.only(bottom: isLast ? 0 : (mobile ? 22 : 28)),
              child: HoverCard(
                padding: EdgeInsets.all(mobile ? 20 : 28),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: <Widget>[
                    Wrap(
                      spacing: 8,
                      runSpacing: 8,
                      children: <Widget>[
                        StatusBadge(
                          label: experience.type,
                          color: context.palette.electricBlueLight,
                          icon: Icons.work_outline_rounded,
                          dense: true,
                        ),
                        StatusBadge(
                          label: experience.duration,
                          color: context.palette.cyan,
                          icon: Icons.schedule_rounded,
                          dense: true,
                        ),
                      ],
                    ),
                    const SizedBox(height: 16),
                    Text(
                      experience.company,
                      style: context.texts.h2.copyWith(
                        fontSize: mobile ? 21 : 25,
                      ),
                    ),
                    const SizedBox(height: 5),
                    Text(
                      experience.role,
                      style: context.texts.bodyStrong.copyWith(
                        fontFamily: AppTextStyles.displayFont,
                        fontSize: mobile ? 15.5 : 17,
                        fontWeight: FontWeight.w600,
                        color: context.palette.electricBlueLight,
                      ),
                    ),
                    const SizedBox(height: 8),
                    MetaItem(
                      icon: Icons.date_range_outlined,
                      text: 'Year: ${experience.period}',
                      textStyle: context.texts.small.copyWith(
                        color: context.palette.textMuted,
                        fontSize: 12.5,
                      ),
                    ),
                    const SizedBox(height: 14),
                    Text(
                      experience.description,
                      style: context.texts.body.copyWith(
                        fontSize: 14.5,
                        height: 1.7,
                      ),
                    ),
                    if (experience.milestone != null) ...<Widget>[
                      const SizedBox(height: 14),
                      Container(
                        padding: EdgeInsets.symmetric(
                          horizontal: 14,
                          vertical: 11,
                        ),
                        decoration: BoxDecoration(
                          color: context.palette.success.withValues(alpha: 0.09),
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(
                            color: context.palette.success.withValues(alpha: 0.28),
                          ),
                        ),
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: <Widget>[
                            Padding(
                              padding: EdgeInsets.only(top: 1),
                              child: Icon(
                                Icons.verified_rounded,
                                size: 17,
                                color: context.palette.success,
                              ),
                            ),
                            const SizedBox(width: 9),
                            Expanded(
                              child: Text(
                                experience.milestone!,
                                style: context.texts.small.copyWith(
                                  color: context.palette.success,
                                  fontWeight: FontWeight.w600,
                                  fontSize: 13,
                                  height: 1.45,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                    const SizedBox(height: 18),
                    for (final String highlight in experience.highlights)
                      Padding(
                        padding: EdgeInsets.only(bottom: 9),
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: <Widget>[
                            Padding(
                              padding: EdgeInsets.only(top: 7),
                              child: Container(
                                width: 6,
                                height: 6,
                                decoration: BoxDecoration(
                                  color: context.palette.electricBlue,
                                  shape: BoxShape.circle,
                                ),
                              ),
                            ),
                            const SizedBox(width: 11),
                            Expanded(
                              child: Text(
                                highlight,
                                style: context.texts.body.copyWith(
                                  color: context.palette.textPrimary.withValues(
                                    alpha: 0.92,
                                  ),
                                  fontSize: 14.5,
                                  height: 1.6,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    const SizedBox(height: 10),
                    Wrap(
                      spacing: 8,
                      runSpacing: 8,
                      children: <Widget>[
                        for (final String tag in experience.tags)
                          TechChip(label: tag, dotColor: context.palette.cyan),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
