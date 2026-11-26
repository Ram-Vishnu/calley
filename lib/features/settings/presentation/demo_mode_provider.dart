import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/storage/prefs.dart';
import '../../../core/storage/secure_storage.dart';
import '../../lists/data/list_model.dart';
import '../../lists/presentation/lists_provider.dart';

final demoModeProvider = StateNotifierProvider<DemoModeNotifier, bool>((ref) {
  return DemoModeNotifier(ref);
});

class DemoModeNotifier extends StateNotifier<bool> {
  final Ref _ref;

  DemoModeNotifier(this._ref) : super(false) {
    _initDemoState();
  }

  Future<void> _initDemoState() async {
    final prefs = await PrefsService.getInstance();
    state = prefs.isDemoMode();
  }

  Future<void> enableDemoMode() async {
    state = true;
    final prefs = await PrefsService.getInstance();
    await prefs.setDemoMode(true);

    await prefs.saveUserData(
      name: 'Swati Demo',
      email: 'swati.demo@calley.com',
      phone: '+91 7676286522',
    );

    await SecureStorageService().saveToken('demo_token_active');
    await SecureStorageService().saveUserId('demo_user_68626f9497757cb741f449b0');

    const demoList = CallingListModel(
      id: 'demo_list_01',
      name: 'Sample Demo Leads List',
      totalCalls: 50,
      pendingCalls: 28,
      doneCalls: 22,
      scheduledCalls: 9,
    );
    await _ref.read(selectedListProvider.notifier).selectList(demoList);
  }

  Future<void> disableDemoMode() async {
    state = false;
    final prefs = await PrefsService.getInstance();
    await prefs.setDemoMode(false);
  }
}
