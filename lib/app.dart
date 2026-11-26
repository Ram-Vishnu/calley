import 'package:flutter/material.dart';
import 'l10n/app_localizations.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'core/router/app_router.dart';
import 'core/storage/prefs.dart';
import 'core/storage/secure_storage.dart';
import 'core/theme/app_theme.dart';
import 'features/language/presentation/language_provider.dart';
import 'features/settings/presentation/theme_provider.dart';

class CalleyApp extends ConsumerWidget {
  final PrefsService prefs;
  final SecureStorageService secureStorage;

  const CalleyApp({
    super.key,
    required this.prefs,
    required this.secureStorage,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final locale = ref.watch(localeProvider);
    final themeMode = ref.watch(themeModeProvider);

    final router = AppRouter.createRouter(
      secureStorage: secureStorage,
      prefs: prefs,
    );

    return MaterialApp.router(
      title: 'Calley – Automatic Call Dialer',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light,
      darkTheme: AppTheme.dark,
      themeMode: themeMode,
      locale: locale,
      supportedLocales: AppLocalizations.supportedLocales,
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      routerConfig: router,
    );
  }
}
