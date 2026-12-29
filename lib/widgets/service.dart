import 'package:flutter/material.dart';
import 'package:portfolio_flutter/theme/app_colors.dart';
import 'package:portfolio_flutter/theme/app_text.dart';
import 'package:portfolio_flutter/widgets/common.dart';

class ServicesAboutSection extends StatelessWidget {
  const ServicesAboutSection({super.key});

  @override
  Widget build(BuildContext context) {
    final isMobile = MediaQuery.of(context).size.width < 1000;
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
            eyebrow: 'About',
            title: 'Building apps that stay fast in production',
            subtitle:
                'Electronics & Telecommunication engineer turned Flutter developer, focused on maintainable mobile products.',
          ),
          SizedBox(height: isMobile ? 36 : 52),
          isMobile
              ? Column(
                  children: [
                    _buildAbout(),
                    const SizedBox(height: 28),
                    _buildServices(),
                    const SizedBox(height: 28),
                    const ContributionGridCard(),
                  ],
                )
              : Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(
                      flex: 6,
                      child: Column(
                        children: [
                          _buildAbout(),
                          const SizedBox(height: 24),
                          const ContributionGridCard(),
                        ],
                      ),
                    ),
                    const SizedBox(width: 28),
                    Expanded(flex: 5, child: _buildServices()),
                  ],
                ),
        ],
      ),
    );
  }

  Widget _buildServices() {
    return WarmCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('What I do', style: AppText.title(fontSize: 24)),
          const SizedBox(height: 8),
          Text(
            'From architecture to store release, I help teams ship Flutter products that stay reliable as they grow.',
            style: AppText.body(fontSize: 15),
          ),
          const SizedBox(height: 24),
          const ServiceItem(
            icon: Icons.phone_android_rounded,
            title: 'Flutter App Development',
            description: 'Production-ready Android and iOS apps with clean, testable structure.',
          ),
          const SizedBox(height: 18),
          const ServiceItem(
            icon: Icons.devices_rounded,
            title: 'Cross-platform Mobile Apps',
            description: 'One codebase, consistent UX, and careful performance on both platforms.',
          ),
          const SizedBox(height: 18),
          const ServiceItem(
            icon: Icons.cloud_outlined,
            title: 'Firebase & API Integration',
            description: 'REST APIs, auth, token refresh, and real-time backends such as Supabase.',
          ),
          const SizedBox(height: 18),
          const ServiceItem(
            icon: Icons.speed_rounded,
            title: 'Performance Optimization',
            description: 'UI jank, memory leaks, and async flows tuned before they reach users.',
          ),
        ],
      ),
    );
  }

  Widget _buildAbout() {
    return WarmCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('About me', style: AppText.headline(fontSize: 32)),
          const SizedBox(height: 16),
          Text(
            'I am a Flutter developer currently working at Idea Usher, where I architect and deliver '
            'cross-platform mobile applications. I have shipped 3 production apps to the Google Play Store '
            '— BeLocal Merchant, BeLocal, and Love The Padel — and contribute to 5+ ongoing products.',
            style: AppText.body(),
          ),
          const SizedBox(height: 14),
          Text(
            'My work centers on OOP, MVVM, and clean architecture, with a strong focus on state management, '
            'asynchronous REST APIs, and debugging issues such as memory leaks before they reach testing. '
            'I studied Electronics and Telecommunication Engineering at SGSITS Indore and hold a Flutter & Firebase certification.',
            style: AppText.body(),
          ),
          const SizedBox(height: 28),
          const Wrap(
            spacing: 12,
            runSpacing: 12,
            children: [
              StatItem(value: '3', label: 'Play Store\napps shipped'),
              StatItem(value: '5+', label: 'Ongoing\nproducts'),
              StatItem(value: '1+', label: 'Years of\nexperience'),
            ],
          ),
        ],
      ),
    );
  }
}

class ServiceItem extends StatelessWidget {
  final IconData icon;
  final String title;
  final String description;

  const ServiceItem({
    super.key,
    required this.icon,
    required this.title,
    required this.description,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: AppColors.parchmentSand,
            borderRadius: BorderRadius.circular(14),
            border: Border.all(color: AppColors.linen),
          ),
          child: Icon(icon, color: AppColors.coral, size: 24),
        ),
        const SizedBox(width: 14),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(title, style: AppText.title(fontSize: 17)),
              const SizedBox(height: 4),
              Text(description, style: AppText.body(fontSize: 14, height: 1.5)),
            ],
          ),
        ),
      ],
    );
  }
}

class StatItem extends StatelessWidget {
  final String value;
  final String label;

  const StatItem({
    super.key,
    required this.value,
    required this.label,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 140,
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 16),
      decoration: BoxDecoration(
        color: AppColors.parchmentSand,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.linen),
      ),
      child: Column(
        children: [
          Text(
            value,
            style: AppText.headline(fontSize: 30, color: AppColors.marigold),
          ),
          const SizedBox(height: 6),
          Text(
            label,
            textAlign: TextAlign.center,
            style: AppText.label(fontSize: 12, color: AppColors.clayGray),
          ),
        ],
      ),
    );
  }
}

class ContributionGridCard extends StatelessWidget {
  const ContributionGridCard({super.key});

  @override
  Widget build(BuildContext context) {
    return WarmCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 8,
                height: 8,
                decoration: const BoxDecoration(
                  color: AppColors.olive,
                  shape: BoxShape.circle,
                ),
              ),
              const SizedBox(width: 8),
              Text(
                'Consistent shipping cadence',
                style: AppText.title(fontSize: 18),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Text(
            'A visual of focused build weeks across product work, internships, and personal Flutter projects.',
            style: AppText.body(fontSize: 14),
          ),
          const SizedBox(height: 18),
          const ContributionGrid(),
        ],
      ),
    );
  }
}

class ContributionGrid extends StatelessWidget {
  const ContributionGrid({super.key});

  static const _levels = [
    AppColors.linen,
    Color(0xFFD5E0D4),
    Color(0xFFA8C0AA),
    Color(0xFF7A9A80),
    AppColors.olive,
  ];

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        const rows = 7;
        final columns = (constraints.maxWidth / 16).floor().clamp(12, 28);
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            for (var row = 0; row < rows; row++)
              Padding(
                padding: const EdgeInsets.only(bottom: 4),
                child: Row(
                  children: [
                    for (var col = 0; col < columns; col++)
                      Padding(
                        padding: const EdgeInsets.only(right: 4),
                        child: Container(
                          width: 12,
                          height: 12,
                          decoration: BoxDecoration(
                            color: _levels[_intensity(row, col)],
                            borderRadius: BorderRadius.circular(3),
                          ),
                        ),
                      ),
                  ],
                ),
              ),
            const SizedBox(height: 8),
            Row(
              children: [
                Text('Less', style: AppText.label(fontSize: 11)),
                const SizedBox(width: 8),
                for (final color in _levels)
                  Padding(
                    padding: const EdgeInsets.only(right: 4),
                    child: Container(
                      width: 10,
                      height: 10,
                      decoration: BoxDecoration(
                        color: color,
                        borderRadius: BorderRadius.circular(2),
                      ),
                    ),
                  ),
                Text('More', style: AppText.label(fontSize: 11)),
              ],
            ),
          ],
        );
      },
    );
  }

  int _intensity(int row, int col) {
    final seed = (row * 17 + col * 11 + (col % 5) * 3) % 10;
    if (seed < 2) return 0;
    if (seed < 4) return 1;
    if (seed < 6) return 2;
    if (seed < 8) return 3;
    return 4;
  }
}
