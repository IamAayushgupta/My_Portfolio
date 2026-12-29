import 'package:flutter/material.dart';
import 'package:portfolio_flutter/theme/app_colors.dart';
import 'package:portfolio_flutter/theme/app_text.dart';
import 'package:portfolio_flutter/widgets/common.dart';
import 'package:url_launcher/url_launcher.dart';

class ContactSection extends StatefulWidget {
  const ContactSection({super.key});

  @override
  State<ContactSection> createState() => _ContactSectionState();
}

class _ContactSectionState extends State<ContactSection> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _emailController = TextEditingController();
  final _messageController = TextEditingController();

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _messageController.dispose();
    super.dispose();
  }

  Future<void> _submitForm() async {
    if (!_formKey.currentState!.validate()) return;

    final name = _nameController.text.trim();
    final email = _emailController.text.trim();
    final message = _messageController.text.trim();

    final body = '''
Name: $name
Email: $email

Message:
$message
''';

    final emailUri = Uri.parse(
      "mailto:aayush00768@gmail.com?subject=${Uri.encodeComponent('New message from $name (Portfolio)')}&body=${Uri.encodeComponent(body)}",
    );

    try {
      if (await canLaunchUrl(emailUri)) {
        await launchUrl(emailUri);
        _nameController.clear();
        _emailController.clear();
        _messageController.clear();
      } else if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Could not open email app'),
            backgroundColor: AppColors.terracotta,
          ),
        );
      }
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Failed to launch email app: $e'),
          backgroundColor: AppColors.terracotta,
        ),
      );
    }
  }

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
            eyebrow: 'Contact',
            title: 'Have a project? Let\'s talk.',
            subtitle:
                'Reach out for Flutter roles, product collaborations, or a new mobile build.',
          ),
          SizedBox(height: isMobile ? 32 : 48),
          isMobile
              ? Column(
                  children: [
                    _buildContactInfo(),
                    const SizedBox(height: 24),
                    _buildContactForm(),
                  ],
                )
              : Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(child: _buildContactInfo()),
                    const SizedBox(width: 28),
                    Expanded(child: _buildContactForm()),
                  ],
                ),
        ],
      ),
    );
  }

  Widget _buildContactInfo() {
    return Column(
      children: [
        Container(
          width: double.infinity,
          padding: const EdgeInsets.all(28),
          decoration: BoxDecoration(
            color: AppColors.coral,
            borderRadius: BorderRadius.circular(24),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Let\'s build together',
                style: AppText.headline(fontSize: 32, color: AppColors.white),
              ),
              const SizedBox(height: 12),
              Text(
                'I am available for Flutter engineering roles and selected freelance work. '
                'Share the product, timeline, and the problem you want solved.',
                style: AppText.body(color: AppColors.white, fontSize: 15),
              ),
            ],
          ),
        ),
        const SizedBox(height: 16),
        WarmCard(
          child: Column(
            children: [
              _ContactTile(
                icon: Icons.email_outlined,
                label: 'Email',
                value: 'aayush00768@gmail.com',
                onTap: () => launchPortfolioUrl('mailto:aayush00768@gmail.com'),
              ),
              const Divider(color: AppColors.linen, height: 28),
              _ContactTile(
                icon: Icons.phone_outlined,
                label: 'Phone',
                value: '+91 96919 23610',
                onTap: () => launchPortfolioUrl('tel:+919691923610'),
              ),
              const Divider(color: AppColors.linen, height: 28),
              _ContactTile(
                icon: Icons.work_outline,
                label: 'LinkedIn',
                value: 'aayush-gupta-113277276',
                onTap: () => launchPortfolioUrl(
                  'https://www.linkedin.com/in/aayush-gupta-113277276/',
                ),
              ),
              const Divider(color: AppColors.linen, height: 28),
              _ContactTile(
                icon: Icons.code,
                label: 'GitHub',
                value: 'IamAayushgupta',
                onTap: () => launchPortfolioUrl('https://github.com/IamAayushgupta'),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildContactForm() {
    return WarmCard(
      child: Form(
        key: _formKey,
        child: Column(
          children: [
            _buildTextField(
              controller: _nameController,
              label: 'Name',
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return 'Please enter your name';
                }
                return null;
              },
            ),
            const SizedBox(height: 16),
            _buildTextField(
              controller: _emailController,
              label: 'Email',
              keyboardType: TextInputType.emailAddress,
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return 'Please enter your email';
                }
                if (!value.contains('@')) {
                  return 'Please enter a valid email';
                }
                return null;
              },
            ),
            const SizedBox(height: 16),
            _buildTextField(
              controller: _messageController,
              label: 'Message',
              maxLines: 5,
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return 'Please enter your message';
                }
                return null;
              },
            ),
            const SizedBox(height: 20),
            SizedBox(
              width: double.infinity,
              child: PrimaryButton(
                label: 'Get in Touch',
                expand: true,
                onTap: _submitForm,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTextField({
    required TextEditingController controller,
    required String label,
    int maxLines = 1,
    TextInputType? keyboardType,
    String? Function(String?)? validator,
  }) {
    return TextFormField(
      controller: controller,
      maxLines: maxLines,
      keyboardType: keyboardType,
      validator: validator,
      style: AppText.body(color: AppColors.espresso),
      decoration: InputDecoration(
        labelText: label,
        labelStyle: AppText.label(color: AppColors.clayGray),
        filled: true,
        fillColor: AppColors.canvas,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: const BorderSide(color: AppColors.linen),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: const BorderSide(color: AppColors.linen),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: const BorderSide(color: AppColors.terracotta, width: 1.6),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: const BorderSide(color: AppColors.coral),
        ),
        focusedErrorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: const BorderSide(color: AppColors.coral, width: 1.6),
        ),
      ),
    );
  }
}

class _ContactTile extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;
  final VoidCallback onTap;

  const _ContactTile({
    required this.icon,
    required this.label,
    required this.value,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: AppColors.parchmentSand,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(icon, color: AppColors.coral, size: 20),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(label, style: AppText.label()),
                Text(
                  value,
                  style: AppText.body(
                    fontSize: 15,
                    color: AppColors.espresso,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
