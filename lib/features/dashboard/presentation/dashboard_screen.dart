import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../../core/storage/prefs.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_text_styles.dart';
import '../../../core/widgets/app_bottom_nav.dart';
import '../../../core/widgets/app_button.dart';
import '../../../core/widgets/app_card.dart';
import '../../../core/widgets/app_drawer.dart';
import '../../../core/widgets/stat_tile.dart';
import '../../lists/presentation/calling_lists_bottom_sheet.dart';
import '../../lists/presentation/lists_provider.dart';
import '../../settings/presentation/demo_mode_provider.dart';

class DashboardScreen extends ConsumerStatefulWidget {
  const DashboardScreen({super.key});

  @override
  ConsumerState<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends ConsumerState<DashboardScreen> with SingleTickerProviderStateMixin {
  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();
  String _userName = 'Swati';
  int _navIndex = 1;
  int _touchedIndex = -1;

  @override
  void initState() {
    super.initState();
    _loadUser();
  }

  Future<void> _loadUser() async {
    final prefs = await PrefsService.getInstance();
    setState(() {
      _userName = prefs.getUserName();
    });
  }

  void _showCallingListsBottomSheet() {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => const CallingListsBottomSheet(),
    );
  }

  Future<void> _openUrl(String url) async {
    final uri = Uri.parse(url);
    if (await canLaunchUrl(uri)) {
      await launchUrl(uri, mode: LaunchMode.externalApplication);
    }
  }

  void _onBottomNavTap(int index) {
    setState(() {
      _navIndex = index;
    });
    switch (index) {
      case 0:
        context.go('/home');
        break;
      case 1:
        context.go('/contacts');
        break;
      case 2:
        context.go('/logs');
        break;
      case 3:
        context.go('/schedule');
        break;
    }
  }

  void _onCenterCallTap() {
    context.push('/dialer');
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.appColors;
    final selectedList = ref.watch(selectedListProvider);
    final isDemoMode = ref.watch(demoModeProvider);

    final completedCalls = selectedList?.doneCalls ?? 22;
    final totalCalls = selectedList?.totalCalls ?? 50;
    final goalProgress = totalCalls > 0 ? (completedCalls / totalCalls).clamp(0.0, 1.0) : 0.0;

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
          title: const Text('Dashboard'),
          actions: [
            IconButton(
              icon: const Icon(Icons.headset_mic_outlined),
              onPressed: () => _openUrl('https://wa.me/917676286522'),
            ),
            IconButton(
              icon: Stack(
                children: [
                  const Icon(Icons.notifications_none),
                  Positioned(
                    right: 2,
                    top: 2,
                    child: Container(
                      width: 8,
                      height: 8,
                      decoration: BoxDecoration(
                        color: colors.error,
                        shape: BoxShape.circle,
                      ),
                    ),
                  ),
                ],
              ),
              onPressed: () => context.push('/notifications'),
            ),
            IconButton(
              icon: const Icon(Icons.menu),
              onPressed: () => _scaffoldKey.currentState?.openDrawer(),
            ),
          ],
        ),
        body: SafeArea(
          child: Column(
            children: [
              Expanded(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      if (isDemoMode) ...[
                        Container(
                          width: double.infinity,
                          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                          margin: const EdgeInsets.only(bottom: 12),
                          decoration: BoxDecoration(
                            color: colors.primaryContainer,
                            borderRadius: BorderRadius.circular(10),
                            border: Border.all(color: colors.primary.withOpacity(0.4)),
                          ),
                          child: Row(
                            children: [
                              Icon(Icons.rocket_launch_outlined, size: 18, color: colors.primary),
                              const SizedBox(width: 8),
                              Expanded(
                                child: Text(
                                  'Demo Mode Active • Displaying Live Sample Data',
                                  style: AppTextStyles.bodySmall(colors.primary).copyWith(fontWeight: FontWeight.w700),
                                ),
                              ),
                            ],
                          ),
                        ).animate().fadeIn().slideY(begin: -0.2, end: 0),
                      ],

                      // Greeting Header
                      Container(
                        padding: const EdgeInsets.all(16),
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            colors: [colors.primary, colors.navy],
                            begin: Alignment.topLeft,
                            end: Alignment.bottomRight,
                          ),
                          borderRadius: BorderRadius.circular(16),
                          boxShadow: [
                            BoxShadow(
                              color: colors.primary.withOpacity(0.25),
                              blurRadius: 10,
                              offset: const Offset(0, 4),
                            ),
                          ],
                        ),
                        child: Row(
                          children: [
                            CircleAvatar(
                              radius: 24,
                              backgroundColor: Colors.white,
                              child: Text(
                                _userName.isNotEmpty ? _userName[0].toUpperCase() : 'S',
                                style: AppTextStyles.titleMedium(colors.primary),
                              ),
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Row(
                                    children: [
                                      Text(
                                        'Hello $_userName,',
                                        style: AppTextStyles.bodyMedium(Colors.white70),
                                      ),
                                      const SizedBox(width: 6),
                                      Container(
                                        width: 8,
                                        height: 8,
                                        decoration: BoxDecoration(
                                          color: colors.success,
                                          shape: BoxShape.circle,
                                        ),
                                      ),
                                    ],
                                  ),
                                  Text(
                                    'Welcome to Calley!',
                                    style: AppTextStyles.titleLarge(Colors.white),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ).animate().fadeIn(duration: const Duration(milliseconds: 300)).slideY(begin: -0.1, end: 0),
                      const SizedBox(height: 16),

                      // Daily Calling Goal Progress Card
                      AppCard(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text(
                                  "Today's Calling Goal",
                                  style: AppTextStyles.titleMedium(colors.textPrimary),
                                ),
                                Container(
                                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                                  decoration: BoxDecoration(
                                    color: colors.primaryContainer,
                                    borderRadius: BorderRadius.circular(6),
                                  ),
                                  child: Text(
                                    '${(goalProgress * 100).toInt()}% Done',
                                    style: AppTextStyles.bodySmall(colors.primary).copyWith(fontWeight: FontWeight.w700),
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 10),
                            ClipRRect(
                              borderRadius: BorderRadius.circular(6),
                              child: LinearProgressIndicator(
                                value: goalProgress,
                                minHeight: 8,
                                color: colors.primary,
                                backgroundColor: colors.outline.withOpacity(0.3),
                              ),
                            ),
                            const SizedBox(height: 8),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text(
                                  '$completedCalls of $totalCalls Completed',
                                  style: AppTextStyles.bodySmall(colors.textSecondary),
                                ),
                                Text(
                                  '${totalCalls - completedCalls} Remaining',
                                  style: AppTextStyles.bodySmall(colors.warning).copyWith(fontWeight: FontWeight.w600),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ).animate().fadeIn(delay: const Duration(milliseconds: 100)).slideY(begin: 0.1, end: 0),
                      const SizedBox(height: 16),

                      // Quick Analytics Highlights Grid
                      Row(
                        children: [
                          _buildQuickMetricCard(
                            context,
                            title: 'Connect Rate',
                            value: '88%',
                            icon: Icons.trending_up,
                            color: colors.success,
                          ),
                          const SizedBox(width: 12),
                          _buildQuickMetricCard(
                            context,
                            title: 'Avg Duration',
                            value: '1m 45s',
                            icon: Icons.timer_outlined,
                            color: colors.primary,
                          ),
                          const SizedBox(width: 12),
                          _buildQuickMetricCard(
                            context,
                            title: 'Avg Wait',
                            value: '12s',
                            icon: Icons.speed,
                            color: colors.purple,
                          ),
                        ],
                      ).animate().fadeIn(delay: const Duration(milliseconds: 150)).slideY(begin: 0.1, end: 0),
                      const SizedBox(height: 20),

                      if (selectedList == null) ...[
                        // Empty View
                        Container(
                          decoration: BoxDecoration(
                            color: colors.surface,
                            borderRadius: BorderRadius.circular(16),
                            border: Border.all(color: colors.outline),
                          ),
                          child: Column(
                            children: [
                              Container(
                                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                                width: double.infinity,
                                decoration: BoxDecoration(
                                  color: colors.navy,
                                  borderRadius: const BorderRadius.vertical(top: Radius.circular(15)),
                                ),
                                child: Text(
                                  'LOAD NUMBER TO CALL',
                                  style: AppTextStyles.bodySmall(Colors.white).copyWith(
                                    fontWeight: FontWeight.w700,
                                    letterSpacing: 1,
                                  ),
                                ),
                              ),
                              Padding(
                                padding: const EdgeInsets.all(20),
                                child: Column(
                                  children: [
                                    Container(
                                      padding: const EdgeInsets.all(20),
                                      decoration: BoxDecoration(
                                        color: colors.primaryContainer,
                                        shape: BoxShape.circle,
                                      ),
                                      child: Icon(
                                        Icons.phone_callback_rounded,
                                        size: 56,
                                        color: colors.primary,
                                      ),
                                    ),
                                    const SizedBox(height: 16),
                                    Text(
                                      'Visit https://app.getcalley.com to upload numbers that you wish to call using Calley Mobile App.',
                                      style: AppTextStyles.bodyMedium(colors.textPrimary),
                                      textAlign: TextAlign.center,
                                    ),
                                    const SizedBox(height: 12),
                                    GestureDetector(
                                      onTap: () => _openUrl('https://app.getcalley.com'),
                                      child: Text(
                                        'https://app.getcalley.com',
                                        style: AppTextStyles.bodyMedium(colors.primary).copyWith(
                                          fontWeight: FontWeight.w700,
                                          decoration: TextDecoration.underline,
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ).animate().fadeIn().scale(begin: const Offset(0.95, 0.95)),
                      ] else ...[
                        // Active List & Chart Card
                        AppCard(
                          onTap: _showCallingListsBottomSheet,
                          child: Row(
                            children: [
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Row(
                                      children: [
                                        Text(
                                          selectedList.name,
                                          style: AppTextStyles.titleLarge(colors.textPrimary),
                                        ),
                                        const SizedBox(width: 4),
                                        Icon(Icons.keyboard_arrow_down, color: colors.textSecondary),
                                      ],
                                    ),
                                    const SizedBox(height: 4),
                                    Text(
                                      '${selectedList.totalCalls} TOTAL CALLS',
                                      style: AppTextStyles.bodySmall(colors.primary).copyWith(
                                        fontWeight: FontWeight.w700,
                                        letterSpacing: 0.8,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              CircleAvatar(
                                radius: 24,
                                backgroundColor: colors.primaryContainer,
                                child: Text(
                                  selectedList.name.isNotEmpty ? selectedList.name[0].toUpperCase() : 'T',
                                  style: AppTextStyles.titleMedium(colors.primary),
                                ),
                              ),
                            ],
                          ),
                        ).animate().fadeIn(delay: const Duration(milliseconds: 200)).slideY(begin: 0.1, end: 0),
                        const SizedBox(height: 20),

                        // Donut Chart Container
                        SizedBox(
                          height: 210,
                          child: Stack(
                            alignment: Alignment.center,
                            children: [
                              PieChart(
                                PieChartData(
                                  pieTouchData: PieTouchData(
                                    touchCallback: (FlTouchEvent event, pieTouchResponse) {
                                      setState(() {
                                        if (!event.isInterestedForInteractions ||
                                            pieTouchResponse == null ||
                                            pieTouchResponse.touchedSection == null) {
                                          _touchedIndex = -1;
                                          return;
                                        }
                                        _touchedIndex = pieTouchResponse.touchedSection!.touchedSectionIndex;
                                      });
                                    },
                                  ),
                                  borderData: FlBorderData(show: false),
                                  sectionsSpace: 4,
                                  centerSpaceRadius: 65,
                                  sections: [
                                    PieChartSectionData(
                                      color: colors.warning,
                                      value: selectedList.pendingCalls.toDouble(),
                                      title: '',
                                      radius: _touchedIndex == 0 ? 32 : 26,
                                    ),
                                    PieChartSectionData(
                                      color: colors.success,
                                      value: selectedList.doneCalls.toDouble(),
                                      title: '',
                                      radius: _touchedIndex == 1 ? 32 : 26,
                                    ),
                                    PieChartSectionData(
                                      color: colors.purple,
                                      value: selectedList.scheduledCalls.toDouble(),
                                      title: '',
                                      radius: _touchedIndex == 2 ? 32 : 26,
                                    ),
                                  ],
                                ),
                              ),
                              Column(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Text(
                                    '${selectedList.totalCalls}',
                                    style: AppTextStyles.headlineMedium(colors.textPrimary),
                                  ),
                                  Text(
                                    'Total Calls',
                                    style: AppTextStyles.bodySmall(colors.textSecondary),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ).animate().fadeIn(delay: const Duration(milliseconds: 250)).scale(begin: const Offset(0.9, 0.9)),
                        const SizedBox(height: 20),

                        // 3 Stat Tiles
                        Row(
                          children: [
                            StatTile(
                              label: 'Pending',
                              count: selectedList.pendingCalls.toString().padLeft(2, '0'),
                              backgroundColor: colors.warningContainer,
                              textColor: colors.warning,
                              isSelected: _touchedIndex == 0,
                              onTap: () {
                                setState(() {
                                  _touchedIndex = _touchedIndex == 0 ? -1 : 0;
                                });
                              },
                            ),
                            const SizedBox(width: 8),
                            StatTile(
                              label: 'Done',
                              count: selectedList.doneCalls.toString().padLeft(2, '0'),
                              backgroundColor: colors.successContainer,
                              textColor: colors.success,
                              isSelected: _touchedIndex == 1,
                              onTap: () {
                                setState(() {
                                  _touchedIndex = _touchedIndex == 1 ? -1 : 1;
                                });
                              },
                            ),
                            const SizedBox(width: 8),
                            StatTile(
                              label: 'Schedule',
                              count: selectedList.scheduledCalls.toString().padLeft(2, '0'),
                              backgroundColor: colors.purpleContainer,
                              textColor: colors.purple,
                              isSelected: _touchedIndex == 2,
                              onTap: () {
                                setState(() {
                                  _touchedIndex = _touchedIndex == 2 ? -1 : 2;
                                });
                              },
                            ),
                          ],
                        ).animate().fadeIn(delay: const Duration(milliseconds: 300)).slideY(begin: 0.1, end: 0),
                        const SizedBox(height: 24),

                        // Recent Call History Feed Section
                        Text(
                          'Recent Call Activity',
                          style: AppTextStyles.titleMedium(colors.textPrimary),
                        ),
                        const SizedBox(height: 10),

                        AppCard(
                          padding: const EdgeInsets.all(12),
                          child: Column(
                            children: [
                              _buildRecentCallRow(
                                context,
                                name: 'Rajesh Kumar',
                                phone: '+91 9876543210',
                                status: 'Done',
                                time: '10m ago',
                                statusColor: colors.success,
                                icon: Icons.check_circle_outline,
                              ),
                              Divider(height: 16, color: colors.outline.withOpacity(0.4)),
                              _buildRecentCallRow(
                                context,
                                name: 'Priya Sharma',
                                phone: '+91 9812345678',
                                status: 'Pending',
                                time: '25m ago',
                                statusColor: colors.warning,
                                icon: Icons.hourglass_empty,
                              ),
                              Divider(height: 16, color: colors.outline.withOpacity(0.4)),
                              _buildRecentCallRow(
                                context,
                                name: 'Amit Patel',
                                phone: '+91 9988776655',
                                status: 'Scheduled',
                                time: '2:30 PM',
                                statusColor: colors.purple,
                                icon: Icons.calendar_today_outlined,
                              ),
                            ],
                          ),
                        ).animate().fadeIn(delay: const Duration(milliseconds: 350)).slideY(begin: 0.1, end: 0),
                      ],
                    ],
                  ),
                ),
              ),

            // Bottom Action Bar
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              child: Row(
                children: [
                  FloatingActionButton.small(
                    onPressed: () => _openUrl('https://wa.me/917676286522'),
                    backgroundColor: colors.success,
                    elevation: 0,
                    child: const Icon(Icons.chat_bubble_outline, color: Colors.white),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: AppButton(
                      text: 'Start Calling Now',
                      onPressed: () {
                        if (selectedList == null) {
                          _showCallingListsBottomSheet();
                        } else {
                          context.push('/dialer', extra: {'listName': selectedList.name});
                        }
                      },
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: AppBottomNav(
        currentIndex: _navIndex,
        onTap: _onBottomNavTap,
        onCallTap: _onCenterCallTap,
      ),
    ),
  );
}

  Widget _buildQuickMetricCard(
    BuildContext context, {
    required String title,
    required String value,
    required IconData icon,
    required Color color,
  }) {
    final colors = context.appColors;

    return Expanded(
      child: Container(
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: colors.surface,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: colors.outline.withOpacity(0.6)),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(icon, size: 16, color: color),
                const SizedBox(width: 4),
                Expanded(
                  child: Text(
                    title,
                    style: AppTextStyles.bodySmall(colors.textSecondary),
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 6),
            Text(
              value,
              style: AppTextStyles.titleMedium(colors.textPrimary).copyWith(
                fontWeight: FontWeight.w700,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildRecentCallRow(
    BuildContext context, {
    required String name,
    required String phone,
    required String status,
    required String time,
    required Color statusColor,
    required IconData icon,
  }) {
    final colors = context.appColors;

    return Row(
      children: [
        Icon(icon, size: 20, color: statusColor),
        const SizedBox(width: 10),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                name,
                style: AppTextStyles.bodyMedium(colors.textPrimary).copyWith(
                  fontWeight: FontWeight.w600,
                ),
              ),
              Text(
                phone,
                style: AppTextStyles.bodySmall(colors.textSecondary),
              ),
            ],
          ),
        ),
        Column(
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
              decoration: BoxDecoration(
                color: statusColor.withOpacity(0.15),
                borderRadius: BorderRadius.circular(4),
              ),
              child: Text(
                status,
                style: AppTextStyles.bodySmall(statusColor).copyWith(fontWeight: FontWeight.w700),
              ),
            ),
            const SizedBox(height: 2),
            Text(
              time,
              style: AppTextStyles.bodySmall(colors.textSecondary),
            ),
          ],
        ),
      ],
    );
  }
}
