import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:go_router/go_router.dart';
import 'package:package_info_plus/package_info_plus.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_text_styles.dart';
import '../../../core/widgets/app_card.dart';
import '../../../core/widgets/calley_logo.dart';

class AboutScreen extends StatefulWidget {
  const AboutScreen({super.key});

  @override
  State<AboutScreen> createState() => _AboutScreenState();
}

class _AboutScreenState extends State<AboutScreen> {
  String _appVersion = '1.0.1.52';

  @override
  void initState() {
    super.initState();
    _loadVersion();
  }

  Future<void> _loadVersion() async {
    try {
      final info = await PackageInfo.fromPlatform();
      setState(() {
        _appVersion = '${info.version} (Build ${info.buildNumber})';
      });
    } catch (_) {}
  }

  Future<void> _openUrl(String url) async {
    final uri = Uri.parse(url);
    if (await canLaunchUrl(uri)) {
      await launchUrl(uri, mode: LaunchMode.externalApplication);
    }
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.appColors;

    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (didPop, result) {
        if (!didPop) {
          context.pop();
        }
      },
      child: Scaffold(
        backgroundColor: colors.background,
        appBar: AppBar(
          leading: IconButton(
            icon: const Icon(Icons.arrow_back),
            onPressed: () => context.pop(),
          ),
          title: const Text('About Us'),
        ),
        body: SafeArea(
          child: ListView(
            padding: const EdgeInsets.all(20),
            children: [
              // Logo Banner Card
              AppCard(
                padding: const EdgeInsets.all(24),
                child: Column(
                  children: [
                    const CalleyLogo(size: 80),
                    const SizedBox(height: 12),
                    Text(
                      'Empowering Teams with Automatic Calling',
                      style: AppTextStyles.bodyMedium(colors.textSecondary),
                      textAlign: TextAlign.center,
                    ),
                  ],
                ),
              ).animate().fadeIn().scale(begin: const Offset(0.95, 0.95)),
              const SizedBox(height: 20),

              // Overview Section
              Text(
                'WHAT IS CALLEY?',
                style: AppTextStyles.bodySmall(colors.textSecondary).copyWith(
                  fontWeight: FontWeight.w700,
                  letterSpacing: 1.2,
                ),
              ),
              const SizedBox(height: 8),
              AppCard(
                child: Text(
                  'Calley is an automatic call dialer application engineered for sales teams, telesales agents, and customer support representatives. Calley enables seamless calling directly from your phone while connecting with the Calley Web Panel for real-time contact list synchronization, status tracking, and campaign analytics.',
                  style: AppTextStyles.bodyMedium(colors.textPrimary),
                ),
              ).animate().fadeIn(delay: const Duration(milliseconds: 100)).slideY(begin: 0.1, end: 0),
              const SizedBox(height: 20),

              // Key Features Highlight
              Text(
                'KEY HIGHLIGHTS',
                style: AppTextStyles.bodySmall(colors.textSecondary).copyWith(
                  fontWeight: FontWeight.w700,
                  letterSpacing: 1.2,
                ),
              ),
              const SizedBox(height: 8),
              AppCard(
                child: Column(
                  children: [
                    _buildFeatureRow(context, Icons.speed, 'Hands-Free Auto Dialer', 'Call up to 1000 contacts daily effortlessly.'),
                    const Divider(height: 20),
                    _buildFeatureRow(context, Icons.sync_alt, 'Web Panel Synchronization', 'Upload CSV/Excel contact lists on app.getcalley.com.'),
                    const Divider(height: 20),
                    _buildFeatureRow(context, Icons.analytics_outlined, 'Real-Time Analytics', 'Track pending, done, and scheduled calls in visual charts.'),
                    const Divider(height: 20),
                    _buildFeatureRow(context, Icons.language, 'Multi-Language Support', 'Localized in 9 languages including Indic and European languages.'),
                  ],
                ),
              ).animate().fadeIn(delay: const Duration(milliseconds: 200)).slideY(begin: 0.1, end: 0),
              const SizedBox(height: 20),

              // Contact & Support Card
              AppCard(
                child: Column(
                  children: [
                    ListTile(
                      leading: Icon(Icons.language, color: colors.primary),
                      title: Text('Web Panel', style: AppTextStyles.bodyMedium(colors.textPrimary)),
                      subtitle: Text('app.getcalley.com', style: AppTextStyles.bodySmall(colors.primary)),
                      onTap: () => _openUrl('https://app.getcalley.com'),
                    ),
                    Divider(height: 1, color: colors.outline.withOpacity(0.5)),
                    ListTile(
                      leading: Icon(Icons.email_outlined, color: colors.primary),
                      title: Text('Email Support', style: AppTextStyles.bodyMedium(colors.textPrimary)),
                      subtitle: Text('support@getcalley.com', style: AppTextStyles.bodySmall(colors.primary)),
                      onTap: () => _openUrl('mailto:support@getcalley.com'),
                    ),
                    Divider(height: 1, color: colors.outline.withOpacity(0.5)),
                    ListTile(
                      leading: Icon(Icons.chat_bubble_outline, color: colors.success),
                      title: Text('WhatsApp Support', style: AppTextStyles.bodyMedium(colors.textPrimary)),
                      subtitle: Text('+91 7676286522', style: AppTextStyles.bodySmall(colors.success)),
                      onTap: () => _openUrl('https://wa.me/917676286522'),
                    ),
                  ],
                ),
              ).animate().fadeIn(delay: const Duration(milliseconds: 300)).slideY(begin: 0.1, end: 0),
              const SizedBox(height: 24),

              Text(
                'Calley Mobile App • Version $_appVersion',
                style: AppTextStyles.bodySmall(colors.textSecondary),
                textAlign: TextAlign.center,
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildFeatureRow(BuildContext context, IconData icon, String title, String subtitle) {
    final colors = context.appColors;

    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: colors.primaryContainer,
            borderRadius: BorderRadius.circular(8),
          ),
          child: Icon(icon, color: colors.primary, size: 20),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(title, style: AppTextStyles.titleMedium(colors.textPrimary)),
              const SizedBox(height: 2),
              Text(subtitle, style: AppTextStyles.bodySmall(colors.textSecondary)),
            ],
          ),
        ),
      ],
    );
  }
}
