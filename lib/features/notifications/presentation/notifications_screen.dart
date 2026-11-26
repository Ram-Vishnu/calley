import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:go_router/go_router.dart';

import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_text_styles.dart';
import '../../../core/widgets/app_card.dart';

class NotificationsScreen extends StatefulWidget {
  const NotificationsScreen({super.key});

  @override
  State<NotificationsScreen> createState() => _NotificationsScreenState();
}

class _NotificationsScreenState extends State<NotificationsScreen> {
  String _selectedFilter = 'All';

  final List<Map<String, dynamic>> _notifications = [
    {
      'title': 'Calling Campaign Completed',
      'body': 'Your auto dialing campaign for "Sample Demo Leads List" has finished (22/50 connected).',
      'time': '10m ago',
      'type': 'Calls',
      'isRead': false,
      'icon': Icons.check_circle_outline,
      'color': Colors.green,
    },
    {
      'title': 'Scheduled Call Reminder',
      'body': 'Upcoming scheduled call with Priya Sharma (+91 9812345678) at 2:30 PM today.',
      'time': '1h ago',
      'type': 'Calls',
      'isRead': false,
      'icon': Icons.alarm_outlined,
      'color': Colors.purple,
    },
    {
      'title': 'Calley Pro Plan Active',
      'body': 'Your Calley Personal Pro plan subscription is active until Dec 2026.',
      'time': '1d ago',
      'type': 'System',
      'isRead': true,
      'icon': Icons.star_outline,
      'color': Colors.amber,
    },
    {
      'title': 'New Feature Available!',
      'body': 'Try the new Call Logs & Schedule Manager feature in Calley mobile app v1.0.1.',
      'time': '2d ago',
      'type': 'Promos',
      'isRead': true,
      'icon': Icons.new_releases_outlined,
      'color': Colors.blue,
    },
  ];

  void _markAllAsRead() {
    setState(() {
      for (var n in _notifications) {
        n['isRead'] = true;
      }
    });
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('All notifications marked as read.')),
    );
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.appColors;

    final filteredList = _selectedFilter == 'All'
        ? _notifications
        : _notifications.where((n) => n['type'] == _selectedFilter).toList();

    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (didPop, result) {
        if (!didPop) {
          context.go('/home');
        }
      },
      child: Scaffold(
        backgroundColor: colors.background,
        appBar: AppBar(
          leading: IconButton(
            icon: const Icon(Icons.arrow_back),
            onPressed: () => context.go('/home'),
          ),
          title: const Text('Notifications'),
          actions: [
            TextButton(
              onPressed: _markAllAsRead,
              child: Text(
                'Mark All Read',
                style: AppTextStyles.bodySmall(colors.primary).copyWith(fontWeight: FontWeight.w600),
              ),
            ),
          ],
        ),
        body: SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Filter Chips
                SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: Row(
                    children: ['All', 'Calls', 'System', 'Promos'].map((filter) {
                      final isSelected = _selectedFilter == filter;
                      return Padding(
                        padding: const EdgeInsets.only(right: 8),
                        child: ChoiceChip(
                          label: Text(filter),
                          selected: isSelected,
                          selectedColor: colors.primary,
                          labelStyle: TextStyle(
                            color: isSelected ? Colors.white : colors.textPrimary,
                            fontWeight: FontWeight.w600,
                          ),
                          onSelected: (val) {
                            setState(() {
                              _selectedFilter = filter;
                            });
                          },
                        ),
                      );
                    }).toList(),
                  ),
                ),
                const SizedBox(height: 16),

                // Notifications List
                Expanded(
                  child: filteredList.isEmpty
                      ? Center(
                          child: Text(
                            'No notifications found',
                            style: AppTextStyles.bodyMedium(colors.textSecondary),
                          ),
                        )
                      : ListView.separated(
                          itemCount: filteredList.length,
                          separatorBuilder: (context, index) => const SizedBox(height: 10),
                          itemBuilder: (context, index) {
                            final item = filteredList[index];
                            final isRead = item['isRead'] as bool;

                            return AppCard(
                              color: isRead ? colors.surface : colors.primaryContainer.withOpacity(0.15),
                              padding: const EdgeInsets.all(14),
                              child: Row(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Container(
                                    padding: const EdgeInsets.all(8),
                                    decoration: BoxDecoration(
                                      color: (item['color'] as Color).withOpacity(0.15),
                                      shape: BoxShape.circle,
                                    ),
                                    child: Icon(
                                      item['icon'] as IconData,
                                      color: item['color'] as Color,
                                      size: 20,
                                    ),
                                  ),
                                  const SizedBox(width: 12),
                                  Expanded(
                                    child: Column(
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        Row(
                                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                          children: [
                                            Expanded(
                                              child: Text(
                                                item['title'].toString(),
                                                style: AppTextStyles.titleMedium(colors.textPrimary).copyWith(
                                                  fontWeight: isRead ? FontWeight.w600 : FontWeight.w800,
                                                ),
                                              ),
                                            ),
                                            if (!isRead)
                                              Container(
                                                width: 8,
                                                height: 8,
                                                decoration: BoxDecoration(
                                                  color: colors.primary,
                                                  shape: BoxShape.circle,
                                                ),
                                              ),
                                          ],
                                        ),
                                        const SizedBox(height: 4),
                                        Text(
                                          item['body'].toString(),
                                          style: AppTextStyles.bodySmall(colors.textSecondary),
                                        ),
                                        const SizedBox(height: 6),
                                        Text(
                                          item['time'].toString(),
                                          style: AppTextStyles.bodySmall(colors.textSecondary).copyWith(
                                            fontSize: 11,
                                          ),
                                        ),
                                      ],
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
