import 'package:material_ui/material_ui.dart';

import '../core/theme/app_colors.dart';
import '../core/theme/app_text_styles.dart';
import '../data/portfolio_data.dart';
import '../models/training_course.dart';
import '../widgets/app_button.dart';
import '../widgets/hover_card.dart';
import '../widgets/icon_tile.dart';
import '../widgets/responsive_card_grid.dart';
import '../widgets/reveal.dart';
import '../widgets/section_header.dart';
import '../widgets/section_shell.dart';
import '../widgets/status_badge.dart';

/// Training & Certifications: three completed training course cards.
class TrainingSection extends StatelessWidget {
  const TrainingSection({super.key});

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
              eyebrow: 'Professional Learning',
              title: 'Training & Certifications',
              subtitle:
                  'Completed training courses that built my foundations in '
                  'networking, security, and practical IT support.',
            ),
          ),
          SizedBox(height: mobile ? 36 : 48),
          ResponsiveCardGrid(
            spacing: 20,
            children: <Widget>[
              for (int i = 0; i < PortfolioData.trainings.length; i++)
                Reveal(
                  delay: Duration(milliseconds: 80 + i * 90),
                  child: _TrainingCard(course: PortfolioData.trainings[i]),
                ),
            ],
          ),
        ],
      ),
    );
  }
}

class _TrainingCard extends StatelessWidget {
  const _TrainingCard({required this.course});

  final TrainingCourse course;

  void _showCertificate(BuildContext context) {
    final String? asset = course.certificateImageAsset;
    if (asset == null) return;

    showDialog<void>(
      context: context,
      builder: (BuildContext dialogContext) => Dialog(
        backgroundColor: Colors.transparent,
        insetPadding: EdgeInsets.all(24),
        child: ConstrainedBox(
          constraints: BoxConstraints(maxWidth: 720),
          child: Container(
            padding: EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: context.palette.surface,
              borderRadius: BorderRadius.circular(20),
              border: Border.all(color: context.palette.borderStrong),
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: <Widget>[
                Row(
                  children: <Widget>[
                    Expanded(
                      child: Text(
                        '${course.title} — Certificate',
                        style: context.texts.h3.copyWith(fontSize: 17),
                      ),
                    ),
                    IconButton(
                      tooltip: 'Close',
                      onPressed: () => Navigator.of(dialogContext).pop(),
                      icon: Icon(Icons.close_rounded),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                ClipRRect(
                  borderRadius: BorderRadius.circular(12),
                  child: Image.asset(
                    asset,
                    fit: BoxFit.contain,
                    errorBuilder: (_, _, _) => Padding(
                      padding: EdgeInsets.all(24),
                      child: Text(
                        'Certificate image could not be loaded.',
                        style: context.texts.body,
                      ),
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

  @override
  Widget build(BuildContext context) {
    final bool mobile = MediaQuery.sizeOf(context).width < 640;
    final bool hasCertificate = course.certificateImageAsset != null;

    return HoverCard(
      padding: EdgeInsets.all(mobile ? 22 : 24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Row(
            children: <Widget>[
              IconTile(icon: course.icon, size: 50, radius: 14),
              const SizedBox(width: 14),
              Expanded(
                child: Align(
                  alignment: Alignment.centerRight,
                  child: StatusBadge(
                    label: course.statusLabel,
                    color: context.palette.success,
                    icon: Icons.check_circle_rounded,
                    dense: true,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 20),
          Text(
            course.title,
            style: context.texts.h3.copyWith(fontSize: 19),
          ),
          if (course.provider != null) ...<Widget>[
            const SizedBox(height: 4),
            Text(
              course.provider!,
              style: context.texts.small.copyWith(
                color: context.palette.electricBlueLight,
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
          const SizedBox(height: 10),
          Text(
            course.description,
            style: context.texts.body.copyWith(fontSize: 14.5, height: 1.68),
          ),
          if (hasCertificate) ...<Widget>[
            const SizedBox(height: 16),
            AppButton(
              label: 'View Certificate',
              icon: Icons.workspace_premium_outlined,
              variant: AppButtonVariant.ghost,
              compact: true,
              onPressed: () => _showCertificate(context),
            ),
          ],
        ],
      ),
    );
  }
}
