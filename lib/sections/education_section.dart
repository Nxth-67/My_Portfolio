import 'package:material_ui/material_ui.dart';

import '../core/theme/app_colors.dart';
import '../core/theme/app_text_styles.dart';
import '../data/portfolio_data.dart';
import '../models/education.dart';
import '../widgets/hover_card.dart';
import '../widgets/icon_tile.dart';
import '../widgets/meta_item.dart';
import '../widgets/reveal.dart';
import '../widgets/section_header.dart';
import '../widgets/section_shell.dart';
import '../widgets/status_badge.dart';
import '../widgets/tech_chip.dart';

/// Education: ITC degree details and relevant academic subjects.
class EducationSection extends StatelessWidget {
  const EducationSection({super.key});

  @override
  Widget build(BuildContext context) {
    final double width = MediaQuery.sizeOf(context).width;
    final bool mobile = width < 640;
    final Education education = PortfolioData.education;

    return SectionShell(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          const Reveal(
            child: SectionHeader(
              eyebrow: 'Academic Background',
              title: 'Education',
              subtitle:
                  'My formal studies and the technical foundation I am '
                  'building at the Institute of Technology of Cambodia.',
            ),
          ),
          SizedBox(height: mobile ? 36 : 48),
          Reveal(
            delay: Duration(milliseconds: 80),
            child: HoverCard(
              padding: EdgeInsets.all(mobile ? 22 : 32),
              radius: 22,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: <Widget>[
                      IconTile(
                        icon: Icons.school_outlined,
                        size: mobile ? 52 : 62,
                        radius: 16,
                      ),
                      SizedBox(width: mobile ? 16 : 22),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: <Widget>[
                            StatusBadge(
                              label: education.status,
                              color: context.palette.cyan,
                            ),
                            const SizedBox(height: 14),
                            Text(
                              education.institution,
                              style: context.texts.h2.copyWith(
                                fontSize: mobile ? 20 : 25,
                              ),
                            ),
                            const SizedBox(height: 6),
                            Text(
                              education.program,
                              style: context.texts.bodyStrong.copyWith(
                                fontFamily: AppTextStyles.displayFont,
                                fontSize: mobile ? 15.5 : 18,
                                fontWeight: FontWeight.w600,
                                color: context.palette.electricBlueLight,
                              ),
                            ),
                            const SizedBox(height: 14),
                            Wrap(
                              spacing: 20,
                              runSpacing: 8,
                              children: <Widget>[
                                MetaItem(
                                  icon: Icons.calendar_month_outlined,
                                  text: education.period,
                                ),
                                MetaItem(
                                  icon: Icons.location_on_outlined,
                                  text: education.location,
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 26),
                  const Divider(height: 1),
                  const SizedBox(height: 24),
                  Text(
                    'Relevant Academic Subjects',
                    style: context.texts.label.copyWith(
                      color: context.palette.textSecondary,
                      fontSize: 13,
                    ),
                  ),
                  const SizedBox(height: 14),
                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: <Widget>[
                      for (final String subject in education.subjects)
                        TechChip(label: subject, dotColor: context.palette.cyan),
                    ],
                  ),
                  if (education.note != null) ...<Widget>[
                    const SizedBox(height: 22),
                    Container(
                      padding: EdgeInsets.all(14),
                      decoration: BoxDecoration(
                        color: context.palette.surfaceHigh.withValues(alpha: 0.45),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: <Widget>[
                          Padding(
                            padding: EdgeInsets.only(top: 2),
                            child: Icon(
                              Icons.info_outline_rounded,
                              size: 18,
                              color: context.palette.textMuted,
                            ),
                          ),
                          const SizedBox(width: 10),
                          Expanded(
                            child: Text(
                              education.note!,
                              style: context.texts.small.copyWith(
                                fontSize: 13,
                                height: 1.55,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
