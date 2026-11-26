import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/network/api_exception.dart';
import '../data/auth_repository.dart';

final authRepositoryProvider = Provider<AuthRepository>((ref) {
  return AuthRepository();
});

class AuthStateNotifier extends StateNotifier<AsyncValue<Map<String, dynamic>?>> {
  final AuthRepository _repository;

  AuthStateNotifier(this._repository) : super(const AsyncValue.data(null));

  Future<bool> register({
    required String username,
    required String email,
    required String password,
    required String phone,
  }) async {
    state = const AsyncValue.loading();
    final res = await _repository.register(
      username: username,
      email: email,
      password: password,
      phone: phone,
    );
    if (res.isSuccess) {
      state = AsyncValue.data(res.dataOrNull);
      return true;
    } else {
      final err = res.errorOrNull ?? const ApiException(message: 'Registration failed');
      state = AsyncValue.error(err.message, StackTrace.current);
      return false;
    }
  }

  Future<bool> sendOtp({required String email}) async {
    final res = await _repository.sendOtp(email: email);
    return res.isSuccess;
  }

  Future<bool> verifyOtp({required String email, required String otp}) async {
    state = const AsyncValue.loading();
    final res = await _repository.verifyOtp(email: email, otp: otp);
    if (res.isSuccess) {
      state = AsyncValue.data(res.dataOrNull);
      return true;
    } else {
      final err = res.errorOrNull ?? const ApiException(message: 'Verification failed');
      state = AsyncValue.error(err.message, StackTrace.current);
      return false;
    }
  }

  Future<bool> login({required String email, required String password}) async {
    state = const AsyncValue.loading();
    final res = await _repository.login(email: email, password: password);
    if (res.isSuccess) {
      state = AsyncValue.data(res.dataOrNull);
      return true;
    } else {
      final err = res.errorOrNull ?? const ApiException(message: 'Login failed');
      state = AsyncValue.error(err.message, StackTrace.current);
      return false;
    }
  }
}

final authStateProvider = StateNotifierProvider<AuthStateNotifier, AsyncValue<Map<String, dynamic>?>>((ref) {
  return AuthStateNotifier(ref.watch(authRepositoryProvider));
});
