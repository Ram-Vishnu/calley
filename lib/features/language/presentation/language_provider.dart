import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/storage/prefs.dart';

final localeProvider = StateNotifierProvider<LocaleNotifier, Locale>((ref) {
  return LocaleNotifier();
});

class LocaleNotifier extends StateNotifier<Locale> {
  LocaleNotifier() : super(const Locale('en')) {
    _initLocale();
  }

  Future<void> _initLocale() async {
    final prefs = await PrefsService.getInstance();
    final code = prefs.getLanguageCode();
    state = Locale(code);
  }

  Future<void> setLocale(String code) async {
    state = Locale(code);
    final prefs = await PrefsService.getInstance();
    await prefs.setLanguageCode(code);
  }
}
