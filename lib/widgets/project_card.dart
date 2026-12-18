import 'package:material_ui/material_ui.dart';

import '../core/theme/app_colors.dart';
import '../core/theme/app_text_styles.dart';
import '../core/utils/link_launcher.dart';
import '../models/project.dart';
import 'app_button.dart';
import 'hover_card.dart';
import 'tech_chip.dart';

/// Project card used automatically when entries are added to
/// `PortfolioData.projects`.
class ProjectCard extends StatelessWidget {
  const ProjectCard({super.key, required this.project});

  final Project project;

  @override
  Widget build(BuildContext context) {
    final bool hasGithub =
        project.githubUrl != null && project.githubUrl!.trim().isNotEmpty;
    final bool hasDemo =
        project.demoUrl != null && project.demoUrl!.trim().isNotEmpty;

    return HoverCard(
      padding: EdgeInsets.zero,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          ClipRRect(
            borderRadius: BorderRadius.vertical(
              top: Radius.circular(19),
            ),
            child: AspectRatio(
              aspectRatio: 16 / 10,
              child: project.imageAsset != null
                  ? Image.asset(
                      project.imageAsset!,
                      fit: BoxFit.cover,
                      errorBuilder: (_, _, _) => _ProjectCoverFallback(),
                    )
                  : _ProjectCoverFallback(),
            ),
          ),
          Padding(
            padding: EdgeInsets.all(22),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                Text(
                  project.name,
                  style: context.texts.h3.copyWith(fontSize: 19),
                ),
                const SizedBox(height: 8),
                Text(
                  project.description,
                  style: context.texts.body.copyWith(
                    fontSize: 14.5,
                    height: 1.65,
                  ),
                ),
                if (project.contribution.trim().isNotEmpty) ...<Widget>[
                  const SizedBox(height: 14),
                  Text(
                    'MY CONTRIBUTION',
                    style: context.texts.eyebrow.copyWith(
                      fontSize: 10.5,
                      letterSpacing: 1.6,
                      color: context.palette.textMuted,
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    project.contribution,
                    style: context.texts.body.copyWith(
                      fontSize: 14,
                      height: 1.6,
                      color: context.palette.textPrimary.withValues(alpha: 0.9),
                    ),
                  ),
                ],
                if (project.technologies.isNotEmpty) ...<Widget>[
                  const SizedBox(height: 14),
                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: <Widget>[
                      for (final String tech in project.technologies)
                        TechChip(label: tech),
                    ],
                  ),
                ],
                if (hasGithub || hasDemo) ...<Widget>[
                  const SizedBox(height: 18),
                  Wrap(
                    spacing: 10,
                    runSpacing: 10,
                    children: <Widget>[
                      if (hasGithub)
                        AppButton(
                          label: 'View Code',
                          icon: Icons.code_rounded,
                          variant: AppButtonVariant.outline,
                          compact: true,
                          onPressed: () =>
                              LinkLauncher.open(context, project.githubUrl!),
                        ),
                      if (hasDemo)
                        AppButton(
                          label: 'Live Demo',
                          icon: Icons.open_in_new_rounded,
                          compact: true,
                          onPressed: () =>
                              LinkLauncher.open(context, project.demoUrl!),
                        ),
                    ],
                  ),
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _ProjectCoverFallback extends StatelessWidget {
  const _ProjectCoverFallback();

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: <Color>[context.palette.surfaceHigh, context.palette.surface],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
      ),
      alignment: Alignment.center,
      child: Icon(
        Icons.code_rounded,
        size: 40,
        color: context.palette.electricBlueLight.withValues(alpha: 0.7),
      ),
    );
  }
}
