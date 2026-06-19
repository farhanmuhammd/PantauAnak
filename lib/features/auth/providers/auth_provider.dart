import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:pantau_anak/features/auth/services/auth_state.dart';

import '../models/login_request.dart';
import '../services/auth_service.dart';

import '../../../core/storage/token_storage.dart';

final authProvider = NotifierProvider<AuthProvider, AuthState>(
  AuthProvider.new,
);

class AuthProvider extends Notifier<AuthState> {
  final _service = AuthService();

  @override
  AuthState build() {
    return AuthState();
  }

  Future<void> login({
    required String username,
    required String password,
  }) async {
    try {
      state = state.copyWith(isLoading: true);

      final result = await _service.login(
        LoginRequest(username: username, password: password),
      );

      await TokenStorage.saveToken(result.token);

      state = state.copyWith(isLoading: false, user: result.user);
    } catch (e) {
      state = state.copyWith(isLoading: false, error: e.toString());
    }
  }

  Future<void> logout() async {
    try {
      state = state.copyWith(isLoading: true);
      await _service.logout();
    } catch (_) {}
    state = state.copyWith(isLoading: false);
    await TokenStorage.removeToken();
  }
}
