import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:package_info_plus/package_info_plus.dart';
import 'package:share_plus/share_plus.dart';

import '../storage/prefs.dart';
import '../storage/secure_storage.dart';
import '../theme/app_colors.dart';
import '../theme/app_text_styles.dart';

class AppDrawer extends StatefulWidget {
  const AppDrawer({super.key});

  @override
  State<AppDrawer> createState() => _AppDrawerState();
}

class _AppDrawerState extends State<AppDrawer> {
  String _userName = 'Swati';
  String _userEmail = 'swati@example.com';
  String _appVersion = '1.0.1.52';

  @override
  void initState() {
    super.initState();
    _loadData();
  }

  Future<void> _loadData() async {
    final prefs = await PrefsService.getInstance();
    setState(() {
      _userName = prefs.getUserName();
      _userEmail = prefs.getUserEmail();
    });

    try {
      final info = await PackageInfo.fromPlatform();
      setState(() {
        _appVersion = '${info.version}.${info.buildNumber}';
      });
    } catch (_) {}
  }

  Future<void> _logout() async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Logout'),
        content: const Text('Are you sure you want to log out of Calley?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () => Navigator.pop(context, true),
            child: const Text('Logout', style: TextStyle(color: Colors.red)),
          ),
        ],
      ),
    );

    if (confirmed == true && mounted) {
      await SecureStorageService().clearAll();
      final prefs = await PrefsService.getInstance();
      await prefs.clearSelectedList();
      if (mounted) {
        context.go('/login');
      }
    }
  }

  void _showComingSoon(String title) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('$title is coming soon!')),
    );
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.appColors;

    return Drawer(
      backgroundColor: colors.surface,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.only(
          topRight: Radius.circular(20),
          bottomRight: Radius.circular(20),
        ),
      ),
      child: SafeArea(
        child: Column(
          children: [
            // Drawer Header
            Container(
              padding: const EdgeInsets.all(20),
              color: colors.navy,
              child: Row(
                children: [
                  CircleAvatar(
                    radius: 24,
                    backgroundColor: colors.primary,
                    child: Text(
                      _userName.isNotEmpty ? _userName[0].toUpperCase() : 'S',
                      style: AppTextStyles.titleMedium(Colors.white),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          '$_userName – Personal',
                          style: AppTextStyles.titleMedium(Colors.white),
                          overflow: TextOverflow.ellipsis,
                        ),
                        const SizedBox(height: 2),
                        Text(
                          _userEmail,
                          style: AppTextStyles.bodySmall(Colors.white70),
                          overflow: TextOverflow.ellipsis,
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 8),

            // Navigation Items
            Expanded(
              child: ListView(
                padding: const EdgeInsets.symmetric(horizontal: 8),
                children: [
                  _buildMenuItem(Icons.star_outline, 'Getting Started', () => _showComingSoon('Getting Started')),
                  _buildMenuItem(Icons.sync, 'Sync Data', () => _showComingSoon('Sync Data')),
                  _buildMenuItem(Icons.emoji_events_outlined, 'Gamification', () => _showComingSoon('Gamification')),
                  _buildMenuItem(Icons.article_outlined, 'Send Logs', () => _showComingSoon('Send Logs')),
                  _buildMenuItem(Icons.settings_outlined, 'Settings', () {
                    Navigator.pop(context);
                    context.push('/settings');
                  }),
                  _buildMenuItem(Icons.help_outline, 'Help?', () => _showComingSoon('Help')),
                  _buildMenuItem(Icons.cancel_outlined, 'Cancel Subscription', () => _showComingSoon('Cancel Subscription')),
                  const Divider(height: 24),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
                    child: Text(
                      'APP INFO',
                      style: AppTextStyles.bodySmall(colors.textSecondary).copyWith(fontWeight: FontWeight.w600),
                    ),
                  ),
                  _buildMenuItem(Icons.info_outline, 'About Us', () {
                    Navigator.pop(context);
                    context.push('/about');
                  }),
                  _buildMenuItem(Icons.privacy_tip_outlined, 'Privacy Policy', () {
                    Navigator.pop(context);
                    context.push('/privacy-policy');
                  }),
                  _buildMenuItem(Icons.share_outlined, 'Share App', () {
                    Share.share('Check out Calley - Automatic Call Dialer app!');
                  }),
                  ListTile(
                    leading: const Icon(Icons.build_circle_outlined, size: 22),
                    title: Text('Version', style: AppTextStyles.bodyMedium(colors.textPrimary)),
                    trailing: Text(_appVersion, style: AppTextStyles.bodySmall(colors.textSecondary)),
                  ),
                  const Divider(height: 24),
                  _buildMenuItem(
                    Icons.logout,
                    'Logout',
                    _logout,
                    textColor: colors.error,
                    iconColor: colors.error,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildMenuItem(
    IconData icon,
    String label,
    VoidCallback onTap, {
    Color? textColor,
    Color? iconColor,
  }) {
    final colors = context.appColors;

    return ListTile(
      leading: Icon(icon, color: iconColor ?? colors.textPrimary, size: 22),
      title: Text(
        label,
        style: AppTextStyles.bodyMedium(textColor ?? colors.textPrimary),
      ),
      onTap: onTap,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
    );
  }
}
