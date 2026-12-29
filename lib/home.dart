import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:portfolio_flutter/theme/app_colors.dart';
import 'package:portfolio_flutter/theme/app_text.dart';
import 'package:portfolio_flutter/widgets/common.dart';
import 'package:portfolio_flutter/widgets/contact.dart';
import 'package:portfolio_flutter/widgets/education.dart';
import 'package:portfolio_flutter/widgets/experience.dart';
import 'package:portfolio_flutter/widgets/footer.dart';
import 'package:portfolio_flutter/widgets/hero_section.dart';
import 'package:portfolio_flutter/widgets/project.dart';
import 'package:portfolio_flutter/widgets/service.dart';
import 'package:portfolio_flutter/widgets/skill.dart';
import 'package:universal_html/html.dart' as html;

class PortfolioHomePage extends StatefulWidget {
  const PortfolioHomePage({super.key});

  @override
  State<PortfolioHomePage> createState() => _PortfolioHomePageState();
}

class _PortfolioHomePageState extends State<PortfolioHomePage> {
  final ScrollController _scrollController = ScrollController();
  final GlobalKey _homeKey = GlobalKey();
  final GlobalKey _aboutKey = GlobalKey();
  final GlobalKey _experienceKey = GlobalKey();
  final GlobalKey _educationKey = GlobalKey();
  final GlobalKey _projectsKey = GlobalKey();
  final GlobalKey _contactKey = GlobalKey();

  void _scrollToSection(GlobalKey key) {
    final targetContext = key.currentContext;
    if (targetContext == null) return;

    final box = targetContext.findRenderObject() as RenderBox?;
    if (box == null) return;

    const navOffset = 96.0;
    final targetOffset =
        box.localToGlobal(Offset.zero).dy + _scrollController.offset - navOffset;

    _scrollController.animateTo(
      targetOffset.clamp(0.0, _scrollController.position.maxScrollExtent),
      duration: const Duration(milliseconds: 800),
      curve: Curves.easeInOut,
    );
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.canvas,
      body: Stack(
        children: [
          SingleChildScrollView(
            controller: _scrollController,
            child: Column(
              children: [
                const SizedBox(height: 84),
                HeroSection(
                  key: _homeKey,
                  onProjectTap: () => _scrollToSection(_projectsKey),
                  onContactTap: () => _scrollToSection(_contactKey),
                  onResumeTap: _downloadResume,
                ),
                const SkillsStrip(),
                ServicesAboutSection(key: _aboutKey),
                ExperienceSection(key: _experienceKey),
                EducationSection(key: _educationKey),
                ProjectsSection(key: _projectsKey),
                ContactSection(key: _contactKey),
                const FooterSection(),
              ],
            ),
          ),
          PortfolioNavBar(
            onNavigate: (section) {
              switch (section) {
                case 'home':
                  _scrollToSection(_homeKey);
                  break;
                case 'about':
                  _scrollToSection(_aboutKey);
                  break;
                case 'experience':
                  _scrollToSection(_experienceKey);
                  break;
                case 'education':
                  _scrollToSection(_educationKey);
                  break;
                case 'projects':
                  _scrollToSection(_projectsKey);
                  break;
                case 'contact':
                  _scrollToSection(_contactKey);
                  break;
              }
            },
          ),
        ],
      ),
    );
  }
}

class PortfolioNavBar extends StatefulWidget {
  final Function(String) onNavigate;

  const PortfolioNavBar({super.key, required this.onNavigate});

  @override
  State<PortfolioNavBar> createState() => _PortfolioNavBarState();
}

class _PortfolioNavBarState extends State<PortfolioNavBar> {
  bool _isMenuOpen = false;

  static const _items = [
    ('Home', 'home'),
    ('About', 'about'),
    ('Experience', 'experience'),
    ('Education', 'education'),
    ('Projects', 'projects'),
    ('Contact', 'contact'),
  ];

  void _handleNavigate(String section) {
    setState(() => _isMenuOpen = false);
    widget.onNavigate(section);
  }

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final isMobile = screenWidth < 1100;

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          decoration: BoxDecoration(
            color: AppColors.overlay,
            border: const Border(
              bottom: BorderSide(color: AppColors.linen, width: 1),
            ),
          ),
          child: SafeArea(
            bottom: false,
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 14),
              child: Row(
                children: [
                  GestureDetector(
                    onTap: () => _handleNavigate('home'),
                    child: Text(
                      'Aayush Gupta',
                      style: AppText.title(fontSize: 20, color: AppColors.espresso),
                    ),
                  ),
                  const Spacer(),
                  if (!isMobile) ...[
                    for (final item in _items) ...[
                      _NavItem(item.$1, () => _handleNavigate(item.$2)),
                      const SizedBox(width: 22),
                    ],
                    PrimaryButton(
                      label: 'Get in Touch',
                      onTap: () => _handleNavigate('contact'),
                    ),
                  ] else
                    IconButton(
                      icon: Icon(_isMenuOpen ? Icons.close : Icons.menu),
                      color: AppColors.espresso,
                      onPressed: () {
                        setState(() => _isMenuOpen = !_isMenuOpen);
                      },
                    ),
                ],
              ),
            ),
          ),
        ),
        if (isMobile && _isMenuOpen)
          Container(
            width: double.infinity,
            color: AppColors.ivory,
            padding: const EdgeInsets.fromLTRB(24, 8, 24, 20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                for (final item in _items)
                  Padding(
                    padding: const EdgeInsets.symmetric(vertical: 8),
                    child: _NavItem(item.$1, () => _handleNavigate(item.$2)),
                  ),
                const SizedBox(height: 8),
                PrimaryButton(
                  label: 'Get in Touch',
                  onTap: () => _handleNavigate('contact'),
                ),
              ],
            ),
          ),
      ],
    );
  }
}

class _NavItem extends StatelessWidget {
  final String title;
  final VoidCallback onTap;

  const _NavItem(this.title, this.onTap);

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Text(
        title,
        style: AppText.body(
          fontSize: 15,
          color: AppColors.charcoalTan,
          fontWeight: FontWeight.w600,
          height: 1.2,
        ),
      ),
    );
  }
}

Future<void> _downloadResume() async {
  final byteData = await rootBundle.load('assets/resume/resume.pdf');
  final blob = html.Blob([byteData.buffer.asUint8List()]);
  final url = html.Url.createObjectUrlFromBlob(blob);

  html.AnchorElement(href: url)
    ..setAttribute('download', 'Aayush_Gupta_Resume.pdf')
    ..click();

  html.Url.revokeObjectUrl(url);
}
