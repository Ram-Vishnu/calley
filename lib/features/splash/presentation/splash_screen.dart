import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:go_router/go_router.dart';

import '../../../core/storage/prefs.dart';
import '../../../core/storage/secure_storage.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_text_styles.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    _navigateToNextScreen();
  }

  Future<void> _navigateToNextScreen() async {
    // Start storage loading in parallel with splash animation
    final prefsFuture = PrefsService.getInstance();
    final tokenFuture = SecureStorageService().getToken();
    final delayFuture = Future.delayed(const Duration(milliseconds: 900));

    final results = await Future.wait([prefsFuture, tokenFuture, delayFuture]);
    if (!mounted) return;

    final prefs = results[0] as PrefsService;
    final token = results[1] as String?;
    final isLoggedIn = token != null && token.isNotEmpty;
    final isFirstLaunch = prefs.isFirstLaunch();

    if (!mounted) return;

    if (isFirstLaunch) {
      context.go('/language');
    } else if (isLoggedIn) {
      context.go('/home');
    } else {
      context.go('/login');
    }
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.appColors;

    return Scaffold(
      backgroundColor: colors.background,
      body: SafeArea(
        child: Stack(
          children: [
            Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Container(
                    width: 104,
                    height: 104,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(24),
                      boxShadow: [
                        BoxShadow(
                          color: colors.primary.withOpacity(0.3),
                          blurRadius: 16,
                          offset: const Offset(0, 6),
                        ),
                      ],
                    ),
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(24),
                      child: Image.asset(
                        'assets/images/calley_logo.png',
                        width: 104,
                        height: 104,
                        fit: BoxFit.cover,
                      ),
                    ),
                  )
                      .animate()
                      .scale(
                        duration: const Duration(milliseconds: 500),
                        curve: Curves.easeOutBack,
                      )
                      .fadeIn(duration: const Duration(milliseconds: 350)),
                  const SizedBox(height: 20),
                  Text(
                    'CALLEY',
                    style: AppTextStyles.displayLarge(colors.textPrimary).copyWith(
                      fontWeight: FontWeight.w900,
                      letterSpacing: 2.0,
                    ),
                  ).animate().fadeIn(delay: const Duration(milliseconds: 150)),
                  const SizedBox(height: 4),
                  Text(
                    'Automatic Call Dialer',
                    style: AppTextStyles.bodyMedium(colors.primary).copyWith(
                      fontWeight: FontWeight.w600,
                      letterSpacing: 0.8,
                    ),
                  ).animate().fadeIn(delay: const Duration(milliseconds: 200)),
                  const SizedBox(height: 36),
                  SizedBox(
                    width: 150,
                    child: LinearProgressIndicator(
                      color: colors.primary,
                      backgroundColor: colors.primaryContainer,
                      minHeight: 4,
                      borderRadius: BorderRadius.circular(2),
                    ),
                  ).animate().fadeIn(delay: const Duration(milliseconds: 250)),
                ],
              ),
            ),
            Positioned(
              bottom: 24,
              left: 0,
              right: 0,
              child: Text(
                'Version 1.0.1.52',
                style: AppTextStyles.bodySmall(colors.textSecondary),
                textAlign: TextAlign.center,
              ).animate().fadeIn(delay: const Duration(milliseconds: 300)),
            ),
          ],
        ),
      ),
    );
  }
}
