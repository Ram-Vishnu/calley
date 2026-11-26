import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:go_router/go_router.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_text_styles.dart';
import '../../../core/widgets/app_card.dart';
import '../../../core/widgets/app_drawer.dart';

class ScheduleScreen extends StatefulWidget {
  const ScheduleScreen({super.key});

  @override
  State<ScheduleScreen> createState() => _ScheduleScreenState();
}

class _ScheduleScreenState extends State<ScheduleScreen> {
  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();

  final List<Map<String, String>> _schedules = [
    {
      'name': 'Priya Sharma',
      'phone': '+91 9812345678',
      'time': '2:30 PM Today',
      'note': 'Follow up on software subscription quote',
      'tag': 'Today'
    },
    {
      'name': 'Vikram Singh',
      'phone': '+91 9654321098',
      'time': '11:00 AM Tomorrow',
      'note': 'Demo meeting for enterprise plan',
      'tag': 'Tomorrow'
    },
    {
      'name': 'Sneha Reddy',
      'phone': '+91 9765432109',
      'time': '4:00 PM Nov 28',
      'note': 'Second discovery call',
      'tag': 'Next Week'
    },
  ];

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
          context.go('/home');
        }
      },
      child: Scaffold(
        key: _scaffoldKey,
        backgroundColor: colors.background,
        drawer: const AppDrawer(),
        appBar: AppBar(
          leading: IconButton(
            icon: const Icon(Icons.arrow_back),
            onPressed: () => context.go('/home'),
          ),
          title: const Text('Call Schedule'),
          actions: [
            IconButton(
              icon: const Icon(Icons.menu),
              onPressed: () => _scaffoldKey.currentState?.openDrawer(),
            ),
          ],
        ),
        body: SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Upcoming Call Reminders',
                  style: AppTextStyles.titleMedium(colors.textPrimary),
                ),
                const SizedBox(height: 12),

                Expanded(
                  child: ListView.separated(
                    itemCount: _schedules.length,
                    separatorBuilder: (context, index) => const SizedBox(height: 12),
                    itemBuilder: (context, index) {
                      final item = _schedules[index];

                      return AppCard(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Row(
                                  children: [
                                    Icon(Icons.event, color: colors.purple, size: 20),
                                    const SizedBox(width: 8),
                                    Text(
                                      item['time']!,
                                      style: AppTextStyles.titleMedium(colors.purple),
                                    ),
                                  ],
                                ),
                                Container(
                                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                                  decoration: BoxDecoration(
                                    color: colors.purpleContainer,
                                    borderRadius: BorderRadius.circular(6),
                                  ),
                                  child: Text(
                                    item['tag']!,
                                    style: AppTextStyles.bodySmall(colors.purple).copyWith(fontWeight: FontWeight.w700),
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 8),
                            Text(
                              item['name']!,
                              style: AppTextStyles.titleLarge(colors.textPrimary),
                            ),
                            Text(
                              item['phone']!,
                              style: AppTextStyles.bodyMedium(colors.textSecondary),
                            ),
                            const SizedBox(height: 8),
                            Text(
                              item['note']!,
                              style: AppTextStyles.bodySmall(colors.textPrimary),
                            ),
                            const SizedBox(height: 12),
                            Align(
                              alignment: Alignment.centerRight,
                              child: OutlinedButton.icon(
                                onPressed: () => _openUrl('tel:${item['phone']}'),
                                icon: const Icon(Icons.call, size: 16, color: Colors.green),
                                label: const Text('Call Now', style: TextStyle(fontSize: 12, color: Colors.green)),
                                style: OutlinedButton.styleFrom(
                                  side: const BorderSide(color: Colors.green),
                                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ).animate().fadeIn(
                            delay: Duration(milliseconds: 60 * index),
                          ).slideY(begin: 0.1, end: 0);
                    },
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
