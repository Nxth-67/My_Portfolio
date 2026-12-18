import 'package:material_ui/material_ui.dart';

import '../core/theme/app_text_styles.dart';
import '../data/portfolio_data.dart';
import '../models/skill_category.dart';
import '../widgets/hover_card.dart';
import '../widgets/icon_tile.dart';
import '../widgets/responsive_card_grid.dart';
import '../widgets/reveal.dart';
import '../widgets/section_header.dart';
import '../widgets/section_shell.dart';
import '../widgets/tech_chip.dart';

/// Technical Skills: six grouped skill cards, with no percentage bars.
class SkillsSection extends StatelessWidget {
  const SkillsSection({super.key});

  @override
  Widget build(BuildContext context) {
    final bool mobile = MediaQuery.sizeOf(context).width < 640;

    return SectionShell(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          const Reveal(
            child: SectionHeader(
              eyebrow: 'Capabilities',
              title: 'Technical Skills',
              subtitle:
                  'Skills I have studied and practised — grouped clearly, '
                  'with no inflated percentages.',
            ),
          ),
          SizedBox(height: mobile ? 36 : 48),
          ResponsiveCardGrid(
            spacing: 20,
            minColumnWidth: 310,
            children: <Widget>[
              for (int i = 0; i < PortfolioData.skillCategories.length; i++)
                Reveal(
                  delay: Duration(milliseconds: 70 + i * 60),
                  child: _SkillCard(
                    category: PortfolioData.skillCategories[i],
                  ),
                ),
            ],
          ),
        ],
      ),
    );
  }
}

class _SkillCard extends StatelessWidget {
  const _SkillCard({required this.category});

  final SkillCategory category;

  @override
  Widget build(BuildContext context) {
    return HoverCard(
      padding: EdgeInsets.all(24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Row(
            children: <Widget>[
              IconTile(icon: category.icon, size: 42, radius: 12),
              const SizedBox(width: 14),
              Expanded(
                child: Text(
                  category.title,
                  style: context.texts.h3.copyWith(fontSize: 18),
                ),
              ),
            ],
          ),
          const SizedBox(height: 18),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: <Widget>[
              for (final String skill in category.skills)
                TechChip(label: skill),
            ],
          ),
        ],
      ),
    );
  }
}
