import 'package:flutter/material.dart';
import 'package:portfolio_flutter/theme/app_colors.dart';
import 'package:portfolio_flutter/theme/app_text.dart';
import 'package:portfolio_flutter/widgets/common.dart';

class EducationSection extends StatelessWidget {
  const EducationSection({super.key});

  @override
  Widget build(BuildContext context) {
    final isMobile = MediaQuery.of(context).size.width < 900;
    final padding = pagePadding(context);

    return Container(
      width: double.infinity,
      padding: EdgeInsets.symmetric(
        horizontal: padding,
        vertical: isMobile ? 48 : 80,
      ),
      child: Column(
        children: [
          const SectionHeader(
            eyebrow: 'Education',
            title: 'Foundations behind the craft',
            subtitle:
                'Engineering training plus focused Flutter certification, applied directly to production mobile work.',
          ),
          SizedBox(height: isMobile ? 32 : 48),
          isMobile
              ? const Column(
                  children: [
                    _EducationCard(),
                    SizedBox(height: 16),
                    _CertificationCard(),
                  ],
                )
              : const IntrinsicHeight(
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Expanded(child: _EducationCard()),
                      SizedBox(width: 20),
                      Expanded(child: _CertificationCard()),
                    ],
                  ),
                ),
        ],
      ),
    );
  }
}

class _EducationCard extends StatelessWidget {
  const _EducationCard();

  @override
  Widget build(BuildContext context) {
    return WarmCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
            decoration: BoxDecoration(
              color: AppColors.marigold.withValues(alpha: 0.14),
              borderRadius: BorderRadius.circular(999),
            ),
            child: Text(
              '2022 – 2026',
              style: AppText.label(
                fontSize: 12,
                color: AppColors.marigold,
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
          const SizedBox(height: 16),
          Text(
            'Bachelor of Engineering',
            style: AppText.headline(fontSize: 26),
          ),
          const SizedBox(height: 6),
          Text(
            'Electronics and Telecommunication Engineering',
            style: AppText.body(
              fontSize: 16,
              color: AppColors.terracotta,
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: 12),
          Text(
            'Shri Govindram Seksaria Institute of Technology & Science, Indore, India',
            style: AppText.body(fontSize: 15),
          ),
          const SizedBox(height: 16),
          Text(
            'CGPA 7.0',
            style: AppText.label(
              fontSize: 13,
              color: AppColors.olive,
              fontWeight: FontWeight.w700,
            ),
          ),
        ],
      ),
    );
  }
}

class _CertificationCard extends StatelessWidget {
  const _CertificationCard();

  @override
  Widget build(BuildContext context) {
    return WarmCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
            decoration: BoxDecoration(
              color: AppColors.olive.withValues(alpha: 0.14),
              borderRadius: BorderRadius.circular(999),
            ),
            child: Text(
              'Certification',
              style: AppText.label(
                fontSize: 12,
                color: AppColors.olive,
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
          const SizedBox(height: 16),
          Text('Flutter & Firebase', style: AppText.headline(fontSize: 26)),
          const SizedBox(height: 12),
          Text(
            'Certified in building Flutter applications with Firebase services, covering app structure, backend integration, and production-ready mobile workflows.',
            style: AppText.body(fontSize: 15),
          ),
        ],
      ),
    );
  }
}
