import 'package:flutter/material.dart';
import 'package:portfolio_flutter/theme/app_colors.dart';
import 'package:portfolio_flutter/theme/app_text.dart';
import 'package:portfolio_flutter/widgets/common.dart';

class HeroSection extends StatelessWidget {
  final VoidCallback onProjectTap;
  final VoidCallback onContactTap;
  final VoidCallback onResumeTap;

  const HeroSection({
    super.key,
    required this.onProjectTap,
    required this.onContactTap,
    required this.onResumeTap,
  });

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final isMobile = screenWidth < 980;
    final padding = pagePadding(context);

    return Container(
      width: double.infinity,
      padding: EdgeInsets.fromLTRB(padding, isMobile ? 36 : 56, padding, isMobile ? 40 : 72),
      child: isMobile
          ? Column(
              children: [
                _buildHeroText(context, isMobile: true),
                const SizedBox(height: 36),
                _buildVisualColumn(isMobile: true),
              ],
            )
          : Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Expanded(flex: 6, child: _buildHeroText(context, isMobile: false)),
                const SizedBox(width: 48),
                Expanded(flex: 5, child: _buildVisualColumn(isMobile: false)),
              ],
            ),
    );
  }

  Widget _buildHeroText(BuildContext context, {required bool isMobile}) {
    return Column(
      crossAxisAlignment:
          isMobile ? CrossAxisAlignment.center : CrossAxisAlignment.start,
      children: [
        const LiveStatusPill(),
        const SizedBox(height: 22),
        Text(
          'Hello, I\'m',
          style: AppText.body(
            fontSize: isMobile ? 16 : 18,
            color: AppColors.clayGray,
            fontWeight: FontWeight.w500,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          'Aayush Gupta',
          textAlign: isMobile ? TextAlign.center : TextAlign.left,
          style: AppText.calligraphy(fontSize: isMobile ? 52 : 78),
        ),
        const SizedBox(height: 8),
        Text(
          'Flutter Developer',
          textAlign: isMobile ? TextAlign.center : TextAlign.left,
          style: AppText.headline(fontSize: isMobile ? 32 : 46),
        ),
        const SizedBox(height: 16),
        ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 560),
          child: Text(
            'I design and ship production Flutter apps with clean architecture, '
            'reliable APIs, and interfaces that feel fast. Currently building '
            'cross-platform products at Idea Usher, with 3 apps live on the Play Store.',
            textAlign: isMobile ? TextAlign.center : TextAlign.left,
            style: AppText.body(fontSize: isMobile ? 15 : 17),
          ),
        ),
        const SizedBox(height: 28),
        Wrap(
          spacing: 12,
          runSpacing: 12,
          alignment: isMobile ? WrapAlignment.center : WrapAlignment.start,
          children: [
            PrimaryButton(
              label: 'Explore Selected Works',
              icon: Icons.arrow_outward_rounded,
              onTap: onProjectTap,
            ),
            PrimaryButton(
              label: 'Get in Touch',
              outlined: true,
              onTap: onContactTap,
            ),
            PrimaryButton(
              label: 'My resume',
              outlined: true,
              icon: Icons.download_rounded,
              onTap: onResumeTap,
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildVisualColumn({required bool isMobile}) {
    return Column(
      children: [
        _buildProfileImage(isMobile: isMobile),
        const SizedBox(height: 20),
        const DeveloperTerminalCard(),
      ],
    );
  }

  Widget _buildProfileImage({required bool isMobile}) {
    final size = isMobile ? 220.0 : 260.0;
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        border: Border.all(color: AppColors.linen, width: 6),
        boxShadow: [
          BoxShadow(
            color: AppColors.terracotta.withValues(alpha: 0.16),
            blurRadius: 36,
            offset: const Offset(0, 16),
          ),
        ],
      ),
      child: ClipOval(
          child: Image.asset(
            'assets/images/profile_photo.jpg',
            fit: BoxFit.cover,
            alignment: const Alignment(0, -0.28),
            width: size,
            height: size,
          ),
      ),
    );
  }
}

class DeveloperTerminalCard extends StatelessWidget {
  const DeveloperTerminalCard({super.key});

  @override
  Widget build(BuildContext context) {
    return WarmCard(
      color: AppColors.parchmentSand,
      padding: const EdgeInsets.fromLTRB(18, 14, 18, 18),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              _dot(AppColors.coral),
              const SizedBox(width: 6),
              _dot(AppColors.marigold),
              const SizedBox(width: 6),
              _dot(AppColors.olive),
              const SizedBox(width: 12),
              Text(
                'aayush-cli.sh',
                style: AppText.mono(
                  fontSize: 12,
                  color: AppColors.marigold,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
          const SizedBox(height: 14),
          _line('\$ whoami', 'aayush gupta'),
          _line('\$ role', 'flutter developer @ idea usher'),
          _line('\$ stack', 'dart · flutter · firebase · rest apis'),
          _line('\$ focus', 'clean architecture · mvvm · performance'),
          _line('\$ status', '3 production apps live on play store', last: true),
        ],
      ),
    );
  }

  Widget _dot(Color color) {
    return Container(
      width: 9,
      height: 9,
      decoration: BoxDecoration(color: color, shape: BoxShape.circle),
    );
  }

  Widget _line(String command, String output, {bool last = false}) {
    return Padding(
      padding: EdgeInsets.only(bottom: last ? 0 : 8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(command, style: AppText.mono(color: AppColors.terracotta, fontSize: 12)),
          Text(output, style: AppText.mono(color: AppColors.charcoalTan, fontSize: 12)),
        ],
      ),
    );
  }
}
