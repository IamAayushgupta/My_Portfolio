import 'package:flutter/material.dart';
import 'package:portfolio_flutter/theme/app_colors.dart';
import 'package:portfolio_flutter/theme/app_text.dart';
import 'package:portfolio_flutter/widgets/common.dart';

class SkillsStrip extends StatelessWidget {
  const SkillsStrip({super.key});

  static const skills = [
    'Dart',
    'Flutter',
    'Firebase',
    'REST APIs',
    'Provider',
    'GetX',
    'Git & GitHub',
    'CI/CD',
    'App Store Deployment',
    'Supabase',
    'SQLite',
  ];

  static const skillGroups = [
    {
      'title': 'Languages',
      'items': ['Dart', 'Java', 'Python', 'SQL'],
    },
    {
      'title': 'Engineering',
      'items': [
        'OOP',
        'DSA',
        'Design Patterns',
        'MVVM',
        'Clean Architecture',
      ],
    },
    {
      'title': 'Tools & Testing',
      'items': [
        'Git/GitHub',
        'Unit Testing',
        'Debugging',
        'Android Studio',
        'VS Code',
        'Postman',
        'Cursor IDE',
      ],
    },
    {
      'title': 'Performance',
      'items': [
        'UI Optimization',
        'Memory Leak Debugging',
        'Async Programming',
      ],
    },
  ];

  @override
  Widget build(BuildContext context) {
    final isMobile = MediaQuery.of(context).size.width < 800;
    final padding = pagePadding(context);

    return Container(
      width: double.infinity,
      color: AppColors.parchmentSand.withValues(alpha: 0.55),
      padding: EdgeInsets.symmetric(horizontal: padding, vertical: isMobile ? 28 : 36),
      child: Column(
        children: [
          isMobile
              ? SizedBox(
                  height: 44,
                  child: ListView.separated(
                    scrollDirection: Axis.horizontal,
                    itemCount: skills.length,
                    separatorBuilder: (_, __) => const SizedBox(width: 12),
                    itemBuilder: (context, index) => SkillChip(skills[index]),
                  ),
                )
              : Wrap(
                  alignment: WrapAlignment.center,
                  spacing: 12,
                  runSpacing: 12,
                  children: skills.map(SkillChip.new).toList(),
                ),
          const SizedBox(height: 28),
          LayoutBuilder(
            builder: (context, constraints) {
              final columns = constraints.maxWidth < 700
                  ? 1
                  : constraints.maxWidth < 1100
                      ? 2
                      : 4;
              final gap = 16.0;
              final width = (constraints.maxWidth - gap * (columns - 1)) / columns;
              return Wrap(
                spacing: gap,
                runSpacing: gap,
                children: skillGroups
                    .map(
                      (group) => SizedBox(
                        width: width,
                        child: WarmCard(
                          padding: const EdgeInsets.all(18),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                group['title'] as String,
                                style: AppText.title(fontSize: 18),
                              ),
                              const SizedBox(height: 12),
                              Wrap(
                                spacing: 8,
                                runSpacing: 8,
                                children: (group['items'] as List<String>)
                                    .map(
                                      (item) => Container(
                                        padding: const EdgeInsets.symmetric(
                                          horizontal: 10,
                                          vertical: 6,
                                        ),
                                        decoration: BoxDecoration(
                                          color: AppColors.parchmentSand,
                                          borderRadius: BorderRadius.circular(999),
                                        ),
                                        child: Text(
                                          item,
                                          style: AppText.label(
                                            fontSize: 12,
                                            color: AppColors.charcoalTan,
                                          ),
                                        ),
                                      ),
                                    )
                                    .toList(),
                              ),
                            ],
                          ),
                        ),
                      ),
                    )
                    .toList(),
              );
            },
          ),
        ],
      ),
    );
  }
}

class SkillChip extends StatelessWidget {
  final String skill;

  const SkillChip(this.skill, {super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 10),
      decoration: BoxDecoration(
        color: AppColors.ivory,
        borderRadius: BorderRadius.circular(999),
        border: Border.all(color: AppColors.linen),
      ),
      child: Text(
        skill,
        style: AppText.label(
          fontSize: 13,
          color: AppColors.charcoalTan,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }
}
