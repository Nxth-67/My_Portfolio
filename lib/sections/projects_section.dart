import 'package:material_ui/material_ui.dart';

import '../core/theme/app_colors.dart';
import '../core/theme/app_text_styles.dart';
import '../data/portfolio_data.dart';
import '../models/project.dart';
import '../widgets/app_button.dart';
import '../widgets/project_card.dart';
import '../widgets/responsive_card_grid.dart';
import '../widgets/reveal.dart';
import '../widgets/section_header.dart';
import '../widgets/section_shell.dart';

/// Projects: shows real project cards when data exists, otherwise an honest
/// "coming soon" state (no invented projects).
class ProjectsSection extends StatelessWidget {
  const ProjectsSection({
    super.key,
    required this.onVisitGithub,
    required this.onContact,
  });

  final VoidCallback onVisitGithub;
  final VoidCallback onContact;

  @override
  Widget build(BuildContext context) {
    final bool mobile = MediaQuery.sizeOf(context).width < 640;
    final List<Project> projects = PortfolioData.projects;

    return SectionShell(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          const Reveal(
            child: SectionHeader(
              eyebrow: 'Portfolio',
              title: 'Projects',
              subtitle:
                  'Academic, personal, and experimental work — shared honestly '
                  'as each project is completed and documented.',
            ),
          ),
          SizedBox(height: mobile ? 36 : 48),
          Reveal(
            delay: Duration(milliseconds: 80),
            child: projects.isEmpty
                ? _ProjectsComingSoon(
                    onVisitGithub: onVisitGithub,
                    onContact: onContact,
                  )
                : ResponsiveCardGrid(
                    spacing: 20,
                    children: <Widget>[
                      for (final Project project in projects)
                        ProjectCard(project: project),
                    ],
                  ),
          ),
        ],
      ),
    );
  }
}

class _ProjectsComingSoon extends StatelessWidget {
  const _ProjectsComingSoon({
    required this.onVisitGithub,
    required this.onContact,
  });

  final VoidCallback onVisitGithub;
  final VoidCallback onContact;

  @override
  Widget build(BuildContext context) {
    final bool mobile = MediaQuery.sizeOf(context).width < 640;

    return Container(
      width: double.infinity,
      padding: EdgeInsets.symmetric(
        horizontal: mobile ? 22 : 48,
        vertical: mobile ? 40 : 60,
      ),
      decoration: BoxDecoration(
        gradient: context.palette.cardGradient,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: context.palette.border),
      ),
      child: Column(
        children: <Widget>[
          Container(
            width: 76,
            height: 76,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(22),
              gradient: LinearGradient(
                colors: <Color>[
                  context.palette.electricBlue.withValues(alpha: 0.28),
                  context.palette.cyan.withValues(alpha: 0.10),
                ],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              border: Border.all(
                color: context.palette.electricBlue.withValues(alpha: 0.4),
              ),
              boxShadow: <BoxShadow>[
                BoxShadow(
                  color: context.palette.electricBlue.withValues(alpha: 0.18),
                  blurRadius: 28,
                  spreadRadius: -6,
                ),
              ],
            ),
            alignment: Alignment.center,
            child: Icon(
              Icons.rocket_launch_outlined,
              size: 34,
              color: context.palette.electricBlueLight,
            ),
          ),
          const SizedBox(height: 24),
          Text(
            'Projects coming soon',
            textAlign: TextAlign.center,
            style: context.texts.h2.copyWith(fontSize: mobile ? 24 : 28),
          ),
          const SizedBox(height: 12),
          ConstrainedBox(
            constraints: BoxConstraints(maxWidth: 540),
            child: Text(
              "I'm currently building and documenting real projects. New work "
              'will be added here as it is completed — meanwhile, feel free to '
              'explore my GitHub or get in touch.',
              textAlign: TextAlign.center,
              style: context.texts.subtitle.copyWith(
                fontSize: 15,
                height: 1.7,
              ),
            ),
          ),
          const SizedBox(height: 26),
          Wrap(
            alignment: WrapAlignment.center,
            spacing: 12,
            runSpacing: 12,
            children: <Widget>[
              AppButton(
                label: 'Visit GitHub',
                icon: Icons.code_rounded,
                onPressed: onVisitGithub,
              ),
              AppButton(
                label: 'Get in Touch',
                icon: Icons.mail_outline_rounded,
                variant: AppButtonVariant.outline,
                onPressed: onContact,
              ),
            ],
          ),
        ],
      ),
    );
  }
}
