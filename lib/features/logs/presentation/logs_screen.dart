import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:go_router/go_router.dart';

import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_text_styles.dart';
import '../../../core/widgets/app_card.dart';
import '../../../core/widgets/app_drawer.dart';

class LogsScreen extends StatefulWidget {
  const LogsScreen({super.key});

  @override
  State<LogsScreen> createState() => _LogsScreenState();
}

class _LogsScreenState extends State<LogsScreen> {
  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();
  String _selectedTab = 'All';

  final List<Map<String, String>> _logs = [
    {
      'name': 'Rajesh Kumar',
      'phone': '+91 9876543210',
      'duration': '02:15',
      'status': 'Done',
      'time': '10:30 AM Today',
      'note': 'Interested in Pro Plan demo'
    },
    {
      'name': 'Priya Sharma',
      'phone': '+91 9812345678',
      'duration': '01:10',
      'status': 'Callback',
      'time': '09:45 AM Today',
      'note': 'Call back tomorrow at 2 PM'
    },
    {
      'name': 'Amit Patel',
      'phone': '+91 9988776655',
      'duration': '03:40',
      'status': 'Done',
      'time': 'Yesterday',
      'note': 'Requested proposal document'
    },
    {
      'name': 'Sneha Reddy',
      'phone': '+91 9765432109',
      'duration': '00:00',
      'status': 'Pending',
      'time': 'Yesterday',
      'note': 'No answer'
    },
  ];

  @override
  Widget build(BuildContext context) {
    final colors = context.appColors;

    final filteredLogs = _selectedTab == 'All'
        ? _logs
        : _logs.where((l) => l['status'] == _selectedTab).toList();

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
          title: const Text('Call Logs'),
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
              children: [
                // Filter Segmented Buttons
                Row(
                  children: ['All', 'Done', 'Callback', 'Pending'].map((tab) {
                    final isSelected = _selectedTab == tab;
                    return Expanded(
                      child: Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 2),
                        child: GestureDetector(
                          onTap: () {
                            setState(() {
                              _selectedTab = tab;
                            });
                          },
                          child: AnimatedContainer(
                            duration: const Duration(milliseconds: 200),
                            padding: const EdgeInsets.symmetric(vertical: 10),
                            decoration: BoxDecoration(
                              color: isSelected ? colors.primary : colors.surface,
                              borderRadius: BorderRadius.circular(10),
                              border: Border.all(
                                color: isSelected ? colors.primary : colors.outline,
                              ),
                            ),
                            child: Text(
                              tab,
                              style: TextStyle(
                                color: isSelected ? Colors.white : colors.textPrimary,
                                fontWeight: FontWeight.w600,
                                fontSize: 13,
                              ),
                              textAlign: TextAlign.center,
                            ),
                          ),
                        ),
                      ),
                    );
                  }).toList(),
                ),
                const SizedBox(height: 16),

                // Logs List
                Expanded(
                  child: filteredLogs.isEmpty
                      ? Center(
                          child: Text(
                            'No call logs found for $_selectedTab',
                            style: AppTextStyles.bodyMedium(colors.textSecondary),
                          ),
                        )
                      : ListView.separated(
                          itemCount: filteredLogs.length,
                          separatorBuilder: (context, index) => const SizedBox(height: 10),
                          itemBuilder: (context, index) {
                            final log = filteredLogs[index];
                            final statusColor = log['status'] == 'Done'
                                ? colors.success
                                : log['status'] == 'Callback'
                                    ? colors.warning
                                    : colors.error;

                            return AppCard(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Row(
                                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                    children: [
                                      Text(
                                        log['name']!,
                                        style: AppTextStyles.titleMedium(colors.textPrimary),
                                      ),
                                      Container(
                                        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                                        decoration: BoxDecoration(
                                          color: statusColor.withOpacity(0.15),
                                          borderRadius: BorderRadius.circular(6),
                                        ),
                                        child: Text(
                                          log['status']!,
                                          style: AppTextStyles.bodySmall(statusColor).copyWith(fontWeight: FontWeight.w700),
                                        ),
                                      ),
                                    ],
                                  ),
                                  const SizedBox(height: 4),
                                  Row(
                                    children: [
                                      Icon(Icons.phone_outlined, size: 14, color: colors.textSecondary),
                                      const SizedBox(width: 4),
                                      Text(log['phone']!, style: AppTextStyles.bodySmall(colors.textSecondary)),
                                      const SizedBox(width: 12),
                                      Icon(Icons.timer_outlined, size: 14, color: colors.textSecondary),
                                      const SizedBox(width: 4),
                                      Text(log['duration']!, style: AppTextStyles.bodySmall(colors.textSecondary)),
                                    ],
                                  ),
                                  if (log['note'] != null && log['note']!.isNotEmpty) ...[
                                    const SizedBox(height: 8),
                                    Container(
                                      padding: const EdgeInsets.all(8),
                                      decoration: BoxDecoration(
                                        color: colors.primaryContainer.withOpacity(0.3),
                                        borderRadius: BorderRadius.circular(8),
                                      ),
                                      child: Row(
                                        children: [
                                          Icon(Icons.note_alt_outlined, size: 14, color: colors.primary),
                                          const SizedBox(width: 6),
                                          Expanded(
                                            child: Text(
                                              log['note']!,
                                              style: AppTextStyles.bodySmall(colors.textPrimary),
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ],
                                ],
                              ),
                            ).animate().fadeIn(
                                  delay: Duration(milliseconds: 50 * index),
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
