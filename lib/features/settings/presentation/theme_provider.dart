import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/storage/prefs.dart';

final themeModeProvider = StateNotifierProvider<ThemeModeNotifier, ThemeMode>((ref) {
  return ThemeModeNotifier();
});

class ThemeModeNotifier extends StateNotifier<ThemeMode> {
  ThemeModeNotifier() : super(ThemeMode.system) {
    _initTheme();
  }

  Future<void> _initTheme() async {
    final prefs = await PrefsService.getInstance();
    final modeStr = prefs.getThemeMode();
    state = _parseThemeMode(modeStr);
  }

  Future<void> setThemeMode(ThemeMode mode) async {
    state = mode;
    final prefs = await PrefsService.getInstance();
    await prefs.setThemeMode(mode.name);
  }

  ThemeMode _parseThemeMode(String name) {
    switch (name) {
      case 'light':
        return ThemeMode.light;
      case 'dark':
        return ThemeMode.dark;
      default:
        return ThemeMode.system;
    }
  }
}
