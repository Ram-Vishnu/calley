import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:go_router/go_router.dart';

import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_text_styles.dart';
import '../../../core/widgets/app_card.dart';

class PrivacyPolicyScreen extends StatelessWidget {
  const PrivacyPolicyScreen({super.key});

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
          title: const Text('Privacy Policy'),
        ),
        body: SafeArea(
          child: ListView(
            padding: const EdgeInsets.all(20),
            children: [
              // Header Card
              AppCard(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          'Privacy Policy',
                          style: AppTextStyles.titleLarge(colors.textPrimary),
                        ),
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                          decoration: BoxDecoration(
                            color: colors.primaryContainer,
                            borderRadius: BorderRadius.circular(6),
                          ),
                          child: Text(
                            'Updated Nov 2026',
                            style: AppTextStyles.bodySmall(colors.primary).copyWith(fontWeight: FontWeight.w700),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 8),
                    Text(
                      'Your privacy and data security are paramount to us at Calley. This policy outlines how we collect, handle, and protect your information when using the Calley mobile app and web panel.',
                      style: AppTextStyles.bodyMedium(colors.textSecondary),
                    ),
                  ],
                ),
              ).animate().fadeIn().slideY(begin: -0.1, end: 0),
              const SizedBox(height: 16),

              // Section 1: Information We Collect
              _buildPolicySection(
                context,
                title: '1. Information We Collect',
                content: 'We collect information you provide directly during registration, including your Name, Email address, and Phone number. When you upload or select calling lists, lead contact details are processed securely to facilitate auto-dialing and report generation.',
              ).animate().fadeIn(delay: const Duration(milliseconds: 100)).slideY(begin: 0.1, end: 0),
              const SizedBox(height: 12),

              // Section 2: Contact List & Phone Permissions
              _buildPolicySection(
                context,
                title: '2. Contact List & Phone Permissions',
                content: 'Calley uses phone calling and contacts permissions exclusively to initiate automated calls for your selected lists, display lead details during active calls, and record call dispositions. We never sell or share your contact lists with third parties.',
              ).animate().fadeIn(delay: const Duration(milliseconds: 150)).slideY(begin: 0.1, end: 0),
              const SizedBox(height: 12),

              // Section 3: Data Security & Encryption
              _buildPolicySection(
                context,
                title: '3. Data Security & Encryption',
                content: 'All sensitive data transmitted between the Calley mobile application and our servers is encrypted in transit using industry-standard TLS 1.3 protocol. User authentication tokens are securely encrypted on your device using hardware-backed keystores.',
              ).animate().fadeIn(delay: const Duration(milliseconds: 200)).slideY(begin: 0.1, end: 0),
              const SizedBox(height: 12),

              // Section 4: Analytics & Cookies
              _buildPolicySection(
                context,
                title: '4. Analytics & Quality Diagnostics',
                content: 'We collect anonymized performance diagnostic telemetry (e.g. call duration metrics, connect success rates) to improve app performance and resolve technical issues.',
              ).animate().fadeIn(delay: const Duration(milliseconds: 250)).slideY(begin: 0.1, end: 0),
              const SizedBox(height: 12),

              // Section 5: Your Rights & Contact Us
              _buildPolicySection(
                context,
                title: '5. Your Rights & Account Deletion',
                content: 'You have the right to inspect, export, or permanently delete your user account and uploaded calling lists at any time via the Calley Web Panel or by contacting privacy@getcalley.com.',
              ).animate().fadeIn(delay: const Duration(milliseconds: 300)).slideY(begin: 0.1, end: 0),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildPolicySection(BuildContext context, {required String title, required String content}) {
    final colors = context.appColors;

    return AppCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: AppTextStyles.titleMedium(colors.textPrimary),
          ),
          const SizedBox(height: 6),
          Text(
            content,
            style: AppTextStyles.bodyMedium(colors.textSecondary),
          ),
        ],
      ),
    );
  }
}
