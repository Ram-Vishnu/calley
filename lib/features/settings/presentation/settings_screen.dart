import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/storage/prefs.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_text_styles.dart';

import 'demo_mode_provider.dart';
import 'theme_provider.dart';

class SettingsScreen extends ConsumerStatefulWidget {
  const SettingsScreen({super.key});

  @override
  ConsumerState<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends ConsumerState<SettingsScreen> {
  String _name = 'Swati';
  String _email = 'swati@example.com';
  String _phone = '+91 7676286522';

  @override
  void initState() {
    super.initState();
    _loadUser();
  }

  Future<void> _loadUser() async {
    final prefs = await PrefsService.getInstance();
    setState(() {
      _name = prefs.getUserName();
      _email = prefs.getUserEmail();
      _phone = prefs.getUserPhone();
    });
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.appColors;
    final currentThemeMode = ref.watch(themeModeProvider);
    final isDemoMode = ref.watch(demoModeProvider);

    return Scaffold(
      backgroundColor: colors.background,
      appBar: AppBar(
        title: const Text('Setting'),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => context.pop(),
        ),
      ),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            // Dark Navy Profile Card
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: colors.navy,
                borderRadius: BorderRadius.circular(16),
              ),
              child: Row(
                children: [
                  CircleAvatar(
                    radius: 28,
                    backgroundColor: colors.primary,
                    child: Text(
                      _name.isNotEmpty ? _name[0].toUpperCase() : 'S',
                      style: AppTextStyles.titleLarge(Colors.white),
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Hello $_name',
                          style: AppTextStyles.titleMedium(Colors.white),
                        ),
                        const SizedBox(height: 2),
                        Text(
                          _email,
                          style: AppTextStyles.bodySmall(Colors.white70),
                        ),
                        Text(
                          _phone,
                          style: AppTextStyles.bodySmall(Colors.white70),
                        ),
                        const SizedBox(height: 6),
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                          decoration: BoxDecoration(
                            color: colors.primaryContainer.withOpacity(0.2),
                            borderRadius: BorderRadius.circular(6),
                          ),
                          child: Text(
                            isDemoMode ? 'Calley Demo Pro Plan' : 'Calley Personal Plan',
                            style: AppTextStyles.bodySmall(colors.primaryContainer),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),

            // Profile Settings Section Header
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 8),
              child: Text(
                'PROFILE SETTINGS',
                style: AppTextStyles.bodySmall(colors.textSecondary).copyWith(
                  fontWeight: FontWeight.w700,
                  letterSpacing: 1.2,
                ),
              ),
            ),

            // Settings Rows Container
            Container(
              decoration: BoxDecoration(
                color: colors.surface,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: colors.outline),
              ),
              child: Column(
                children: [
                  ListTile(
                    leading: Icon(Icons.language_outlined, color: colors.primary),
                    title: Text('App Language', style: AppTextStyles.bodyMedium(colors.textPrimary)),
                    trailing: const Icon(Icons.chevron_right),
                    onTap: () => context.push('/language'),
                  ),
                  Divider(height: 1, color: colors.outline.withOpacity(0.5)),
                  ListTile(
                    leading: Icon(Icons.lock_reset_outlined, color: colors.primary),
                    title: Text('Change Password', style: AppTextStyles.bodyMedium(colors.textPrimary)),
                    trailing: const Icon(Icons.chevron_right),
                    onTap: () {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(content: Text('Change Password feature coming soon!')),
                      );
                    },
                  ),
                  Divider(height: 1, color: colors.outline.withOpacity(0.5)),
                  SwitchListTile(
                    secondary: Icon(Icons.rocket_launch_outlined, color: colors.primary),
                    title: Text('Demo Mode', style: AppTextStyles.bodyMedium(colors.textPrimary)),
                    subtitle: Text(
                      isDemoMode ? 'Active (Display sample data)' : 'Off',
                      style: AppTextStyles.bodySmall(colors.textSecondary),
                    ),
                    value: isDemoMode,
                    activeColor: colors.primary,
                    onChanged: (val) async {
                      if (val) {
                        await ref.read(demoModeProvider.notifier).enableDemoMode();
                        await _loadUser();
                      } else {
                        await ref.read(demoModeProvider.notifier).disableDemoMode();
                        await _loadUser();
                      }
                    },
                  ),
                  Divider(height: 1, color: colors.outline.withOpacity(0.5)),
                  ListTile(
                    leading: Icon(
                      currentThemeMode == ThemeMode.dark ? Icons.dark_mode_outlined : Icons.light_mode_outlined,
                      color: colors.primary,
                    ),
                    title: Text('Theme', style: AppTextStyles.bodyMedium(colors.textPrimary)),
                    subtitle: Text(
                      currentThemeMode == ThemeMode.light
                          ? 'Light'
                          : currentThemeMode == ThemeMode.dark
                              ? 'Dark'
                              : 'System Default',
                      style: AppTextStyles.bodySmall(colors.textSecondary),
                    ),
                    trailing: DropdownButton<ThemeMode>(
                      value: currentThemeMode,
                      underline: const SizedBox(),
                      onChanged: (ThemeMode? mode) {
                        if (mode != null) {
                          ref.read(themeModeProvider.notifier).setThemeMode(mode);
                        }
                      },
                      items: const [
                        DropdownMenuItem(
                          value: ThemeMode.system,
                          child: Text('System'),
                        ),
                        DropdownMenuItem(
                          value: ThemeMode.light,
                          child: Text('Light'),
                        ),
                        DropdownMenuItem(
                          value: ThemeMode.dark,
                          child: Text('Dark'),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
