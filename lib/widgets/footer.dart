import 'package:flutter/material.dart';
import 'package:portfolio_flutter/theme/app_colors.dart';
import 'package:portfolio_flutter/theme/app_text.dart';
import 'package:portfolio_flutter/widgets/common.dart';

class FooterSection extends StatelessWidget {
  const FooterSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 40),
      decoration: const BoxDecoration(
        color: AppColors.parchmentSand,
        border: Border(
          top: BorderSide(color: AppColors.linen, width: 1),
        ),
      ),
      child: Column(
        children: [
          Text(
            'Aayush Gupta',
            style: AppText.calligraphy(fontSize: 40),
          ),
          const SizedBox(height: 8),
          Text(
            'Flutter Developer · Designed with care, all rights reserved.',
            textAlign: TextAlign.center,
            style: AppText.body(fontSize: 14, color: AppColors.clayGray),
          ),
          const SizedBox(height: 24),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              _SocialIcon(
                icon: Icons.code,
                onTap: () => launchPortfolioUrl('https://github.com/IamAayushgupta'),
              ),
              const SizedBox(width: 16),
              _SocialIcon(
                icon: Icons.work_outline,
                onTap: () => launchPortfolioUrl(
                  'https://www.linkedin.com/in/aayush-gupta-113277276/',
                ),
              ),
              const SizedBox(width: 16),
              _SocialIcon(
                icon: Icons.email_outlined,
                onTap: () => launchPortfolioUrl('mailto:aayush00768@gmail.com'),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _SocialIcon extends StatefulWidget {
  final IconData icon;
  final VoidCallback onTap;

  const _SocialIcon({required this.icon, required this.onTap});

  @override
  State<_SocialIcon> createState() => _SocialIconState();
}

class _SocialIconState extends State<_SocialIcon> {
  bool _isHovered = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => setState(() => _isHovered = true),
      onExit: (_) => setState(() => _isHovered = false),
      child: GestureDetector(
        onTap: widget.onTap,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: _isHovered ? AppColors.terracotta : AppColors.ivory,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(
              color: _isHovered ? AppColors.terracotta : AppColors.linen,
            ),
          ),
          child: Icon(
            widget.icon,
            color: _isHovered ? AppColors.white : AppColors.espresso,
            size: 20,
          ),
        ),
      ),
    );
  }
}
