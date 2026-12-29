import 'package:flutter/material.dart';
import 'package:portfolio_flutter/theme/app_colors.dart';
import 'package:portfolio_flutter/theme/app_text.dart';
import 'package:portfolio_flutter/widgets/common.dart';

class ProjectsSection extends StatelessWidget {
  const ProjectsSection({super.key});

  static const projects = [
    {
      'index': '01',
      'code': 'MEDICARE',
      'title': 'Medicare Application',
      'tags': ['Flutter', 'GetX', 'Supabase', 'Postman'],
      'description':
          'A secure pharmacy management app using MVVM and Supabase for real-time inventory synchronization. Includes role-based access control so pharmacy admins and suppliers stay isolated, with query and payload tuning for concurrent sessions.',
      'period': 'June 2026 – Present',
      'github': '',
      'demo': '',
      'image': 'assets/images/default_project.png',
    },
    {
      'index': '02',
      'code': 'EXPENSE',
      'title': 'Smart Expense Tracker',
      'tags': ['Flutter', 'Provider', 'fl_chart', 'SQLite'],
      'description':
          'A cross-platform personal finance tool with Provider for scalable state, fl_chart visualizations, and a local SQL cache for offline transactions. Users can track income and expenses, categorize spending, and review analysis with smooth chart animations.',
      'period': 'Oct 2025 – Dec 2025',
      'github': 'https://github.com/IamAayushgupta/Expense_tracker.git',
      'demo': 'https://expense-tracker-bs2k.vercel.app/',
      'image': 'assets/images/expense_tracker.png',
    },
    {
      'index': '03',
      'code': 'LISTAPP',
      'title': 'Listapp Application',
      'tags': ['Flutter', 'Firebase', 'Pharmacy App'],
      'description':
          'A production-style medical B2B app for supplier discovery, medicine search, and order placement. Includes Firebase authentication, dynamic product listing, supplier pages, and real-time search. Built as a live client requirement during the ListApp internship.',
      'period': 'May 2025 – Aug 2025',
      'github':
          'https://drive.google.com/file/d/1R28axvd_2152Vsh2E41jwY4u0OyE90r8/view?usp=sharing',
      'demo':
          'https://drive.google.com/file/d/1R28axvd_2152Vsh2E41jwY4u0OyE90r8/view?usp=sharing',
      'image': 'assets/images/listapp.png',
    },
    {
      'index': '04',
      'code': 'FLIGHTS',
      'title': 'Flutter Flights',
      'tags': ['Flutter', 'REST API', 'Animations'],
      'description':
          'A responsive flight search and booking UI with advanced animations and real-time REST API integration. Supports destination lookup, cards, filtering, and smooth transitions.',
      'period': '',
      'github': 'https://github.com/IamAayushgupta/flutter_flights.git',
      'demo': 'https://flutter-flights.vercel.app/',
      'image': 'assets/images/flights.png',
    },
    {
      'index': '05',
      'code': 'MAUSAM',
      'title': 'Mausam App',
      'tags': ['Flutter', 'OpenWeatherMap API'],
      'description':
          'A modern weather application with real-time forecasting, temperature, humidity, wind, and rainfall metrics. Fetches live data from OpenWeatherMap and updates the UI with animated weather visuals.',
      'period': '',
      'github': 'https://github.com/IamAayushgupta/flutter_project_mausam.git',
      'demo': 'https://github.com/IamAayushgupta/flutter_project_mausam.git',
      'image': 'assets/images/default_project.png',
    },
    {
      'index': '06',
      'code': 'CHATBOT',
      'title': 'AI Chatbot',
      'tags': ['Flutter', 'Gemini API'],
      'description':
          'A conversational AI chatbot powered by Gemini, with contextual responses, chat UI, message streaming, and real-time state management.',
      'period': '',
      'github': 'https://github.com/IamAayushgupta/flutter_project_Aichatbot.git',
      'demo': 'https://github.com/IamAayushgupta/flutter_project_Aichatbot.git',
      'image': 'assets/images/chatbot.jpeg',
    },
  ];

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final isMobile = screenWidth < 1000;
    final padding = pagePadding(context);

    return Container(
      width: double.infinity,
      color: AppColors.parchmentSand.withValues(alpha: 0.4),
      padding: EdgeInsets.symmetric(
        horizontal: padding,
        vertical: isMobile ? 48 : 80,
      ),
      child: Column(
        children: [
          const SectionHeader(
            eyebrow: 'Selected Works',
            title: 'Projects with real product constraints',
            subtitle:
                'A mix of production pharmacy systems, finance tools, and Flutter experiments that sharpened architecture, APIs, and UI craft.',
          ),
          SizedBox(height: isMobile ? 32 : 52),
          isMobile
              ? Column(
                  children: projects
                      .map(
                        (project) => Padding(
                          padding: const EdgeInsets.only(bottom: 24),
                          child: ProjectCard(project: project),
                        ),
                      )
                      .toList(),
                )
              : Wrap(
                  spacing: 24,
                  runSpacing: 24,
                  children: projects
                      .map(
                        (project) => SizedBox(
                          width: (screenWidth - padding * 2 - 24) / 2,
                          child: ProjectCard(project: project),
                        ),
                      )
                      .toList(),
                ),
        ],
      ),
    );
  }
}

class ProjectCard extends StatefulWidget {
  final Map<String, dynamic> project;

  const ProjectCard({super.key, required this.project});

  @override
  State<ProjectCard> createState() => _ProjectCardState();
}

class _ProjectCardState extends State<ProjectCard> {
  bool _isHovered = false;

  @override
  Widget build(BuildContext context) {
    final github = (widget.project['github'] as String?) ?? '';
    final demo = (widget.project['demo'] as String?) ?? '';
    final period = (widget.project['period'] as String?) ?? '';

    return MouseRegion(
      onEnter: (_) => setState(() => _isHovered = true),
      onExit: (_) => setState(() => _isHovered = false),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        transform: Matrix4.translationValues(0, _isHovered ? -6 : 0, 0),
        decoration: BoxDecoration(
          color: AppColors.ivory,
          borderRadius: BorderRadius.circular(22),
          border: Border.all(
            color: _isHovered ? AppColors.terracotta : AppColors.linen,
          ),
          boxShadow: [
            BoxShadow(
              color: AppColors.espresso.withValues(alpha: _isHovered ? 0.08 : 0.04),
              blurRadius: _isHovered ? 28 : 18,
              offset: const Offset(0, 12),
            ),
          ],
        ),
        child: Padding(
          padding: const EdgeInsets.all(22),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                '${widget.project['index']} / ${widget.project['code']}',
                style: AppText.label(
                  fontSize: 12,
                  color: AppColors.terracotta,
                  fontWeight: FontWeight.w800,
                  letterSpacing: 1.6,
                ),
              ),
              const SizedBox(height: 14),
              ClipRRect(
                borderRadius: BorderRadius.circular(16),
                child: Container(
                  height: 180,
                  width: double.infinity,
                  color: AppColors.parchmentSand,
                  child: Image.asset(
                    widget.project['image'] ?? 'assets/images/default_project.png',
                    fit: BoxFit.cover,
                  ),
                ),
              ),
              const SizedBox(height: 18),
              Text(
                widget.project['title'] as String,
                style: AppText.headline(fontSize: 26),
              ),
              if (period.isNotEmpty) ...[
                const SizedBox(height: 6),
                Text(period, style: AppText.label(color: AppColors.marigold)),
              ],
              const SizedBox(height: 12),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: (widget.project['tags'] as List<String>)
                    .map(
                      (tag) => Container(
                        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                        decoration: BoxDecoration(
                          color: AppColors.parchmentSand,
                          borderRadius: BorderRadius.circular(999),
                        ),
                        child: Text(
                          tag,
                          style: AppText.label(fontSize: 12, color: AppColors.clayGray),
                        ),
                      ),
                    )
                    .toList(),
              ),
              const SizedBox(height: 14),
              Text(
                widget.project['description'] as String,
                style: AppText.body(fontSize: 15),
              ),
              if (github.isNotEmpty || demo.isNotEmpty) ...[
                const SizedBox(height: 20),
                Row(
                  children: [
                    if (github.isNotEmpty)
                      Expanded(
                        child: PrimaryButton(
                          label: 'View GitHub',
                          icon: Icons.code,
                          onTap: () => launchPortfolioUrl(github),
                        ),
                      ),
                    if (github.isNotEmpty && demo.isNotEmpty) const SizedBox(width: 12),
                    if (demo.isNotEmpty)
                      Expanded(
                        child: PrimaryButton(
                          label: 'View project',
                          outlined: true,
                          icon: Icons.open_in_new,
                          onTap: () => launchPortfolioUrl(demo),
                        ),
                      ),
                  ],
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}
