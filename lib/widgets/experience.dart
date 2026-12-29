import 'package:flutter/material.dart';
import 'package:portfolio_flutter/theme/app_colors.dart';
import 'package:portfolio_flutter/theme/app_text.dart';
import 'package:portfolio_flutter/widgets/common.dart';

class ExperienceSection extends StatelessWidget {
  const ExperienceSection({super.key});

  static const roles = [
    {
      'company': 'Idea Usher',
      'title': 'Software Developer (Flutter)',
      'period': 'Jan 2026 – Present',
      'points': [
        'Architected and delivered 3 production cross-platform mobile applications live on the Google Play Store (BeLocal Merchant, BeLocal, and Love The Padel), while contributing to 5+ ongoing projects with clean, maintainable architectures.',
        'Used state management for reactive programming, optimizing state propagation and reducing boilerplate by 25%.',
        'Integrated complex asynchronous REST APIs with error handling, payload parsing, and secure token refresh.',
        'Participated in Agile sprints, technical discussions, and code reviews to keep a high engineering standard.',
      ],
    },
    {
      'company': 'ListApp Pharmatech Pvt Ltd',
      'title': 'Software Developer (Flutter) Intern',
      'period': 'May 2025 – Aug 2025',
      'points': [
        'Developed core inventory features in Flutter, including a high-performance REST API search filter that reduced pharmacy product query latency.',
        'Collaborated on code reviews and debugging sprints with Android Studio and Postman, catching critical memory leaks before testing.',
      ],
    },
  ];

  @override
  Widget build(BuildContext context) {
    final isMobile = MediaQuery.of(context).size.width < 800;
    final padding = pagePadding(context);

    return Container(
      width: double.infinity,
      color: AppColors.parchmentSand.withValues(alpha: 0.45),
      padding: EdgeInsets.symmetric(
        horizontal: padding,
        vertical: isMobile ? 48 : 80,
      ),
      child: Column(
        children: [
          const SectionHeader(
            eyebrow: 'Experience',
            title: 'Roles that shaped the work',
            subtitle:
                'Hands-on Flutter delivery across internships and production teams, from pharmacy workflows to Play Store launches.',
          ),
          SizedBox(height: isMobile ? 32 : 48),
          ...roles.asMap().entries.map((entry) {
            final index = entry.key;
            final role = entry.value;
            return Padding(
              padding: EdgeInsets.only(bottom: index == roles.length - 1 ? 0 : 20),
              child: WarmCard(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Wrap(
                      spacing: 12,
                      runSpacing: 8,
                      crossAxisAlignment: WrapCrossAlignment.center,
                      children: [
                        Text(
                          role['company'] as String,
                          style: AppText.headline(fontSize: 26),
                        ),
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                          decoration: BoxDecoration(
                            color: AppColors.marigold.withValues(alpha: 0.14),
                            borderRadius: BorderRadius.circular(999),
                          ),
                          child: Text(
                            role['period'] as String,
                            style: AppText.label(
                              fontSize: 12,
                              color: AppColors.marigold,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 6),
                    Text(
                      role['title'] as String,
                      style: AppText.body(
                        fontSize: 16,
                        color: AppColors.terracotta,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(height: 16),
                    ...(role['points'] as List<String>).map(
                      (point) => Padding(
                        padding: const EdgeInsets.only(bottom: 10),
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Padding(
                              padding: EdgeInsets.only(top: 8),
                              child: Icon(Icons.circle, size: 7, color: AppColors.coral),
                            ),
                            const SizedBox(width: 10),
                            Expanded(child: Text(point, style: AppText.body(fontSize: 15))),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            );
          }),
        ],
      ),
    );
  }
}
