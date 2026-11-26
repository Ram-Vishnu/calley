import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/storage/prefs.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_text_styles.dart';
import '../../../core/widgets/app_button.dart';
import '../data/language_model.dart';
import 'language_provider.dart';

class LanguageScreen extends ConsumerStatefulWidget {
  const LanguageScreen({super.key});

  @override
  ConsumerState<LanguageScreen> createState() => _LanguageScreenState();
}

class _LanguageScreenState extends ConsumerState<LanguageScreen> {
  String _selectedCode = 'en';

  @override
  void initState() {
    super.initState();
    _selectedCode = ref.read(localeProvider).languageCode;
  }

  Future<void> _onSelect() async {
    await ref.read(localeProvider.notifier).setLocale(_selectedCode);
    final prefs = await PrefsService.getInstance();
    await prefs.setFirstLaunchCompleted();
    if (mounted) {
      context.go('/register');
    }
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.appColors;

    return Scaffold(
      backgroundColor: colors.background,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const SizedBox(height: 12),
              Text(
                'Choose Your Language',
                style: AppTextStyles.titleLarge(colors.textPrimary),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 20),

              // Language List Card
              Expanded(
                child: Container(
                  decoration: BoxDecoration(
                    color: colors.surface,
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(color: colors.outline),
                  ),
                  child: ListView.separated(
                    padding: const EdgeInsets.symmetric(vertical: 8),
                    itemCount: AppLanguage.supportedLanguages.length,
                    separatorBuilder: (context, index) => Divider(
                      height: 1,
                      color: colors.outline.withOpacity(0.5),
                      indent: 16,
                      endIndent: 16,
                    ),
                    itemBuilder: (context, index) {
                      final lang = AppLanguage.supportedLanguages[index];
                      final isSelected = _selectedCode == lang.code;

                      return ListTile(
                        contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 2),
                        title: Text(
                          lang.nativeName,
                          style: AppTextStyles.titleMedium(colors.textPrimary).copyWith(
                            fontWeight: isSelected ? FontWeight.w700 : FontWeight.w500,
                          ),
                        ),
                        subtitle: Text(
                          lang.caption,
                          style: AppTextStyles.bodySmall(colors.textSecondary),
                        ),
                        trailing: Radio<String>(
                          value: lang.code,
                          groupValue: _selectedCode,
                          activeColor: colors.primary,
                          onChanged: (val) {
                            if (val != null) {
                              setState(() {
                                _selectedCode = val;
                              });
                            }
                          },
                        ),
                        onTap: () {
                          setState(() {
                            _selectedCode = lang.code;
                          });
                        },
                      ).animate().fadeIn(
                            delay: Duration(milliseconds: 40 * index),
                            duration: const Duration(milliseconds: 250),
                          ).slideY(begin: 0.1, end: 0);
                    },
                  ),
                ),
              ),
              const SizedBox(height: 20),

              // Select Pinned Button
              AppButton(
                text: 'Select',
                onPressed: _onSelect,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
