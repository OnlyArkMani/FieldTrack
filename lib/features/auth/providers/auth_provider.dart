import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'auth_repository.dart';
import '../../../core/network/secure_token_storage.dart';

final authProvider = StateNotifierProvider<AuthNotifier, AuthState>((ref) {
  final notifier = AuthNotifier(
    ref.watch(authRepositoryProvider),
    ref.watch(secureTokenStorageProvider),
  );
  
  return notifier;
});

class AuthState {
  final bool isAuthenticated;
  final bool isLoading;
  final String? jwtToken;
  final String? userRole;
  final String? error;

  AuthState({
    this.isAuthenticated = false,
    this.isLoading = false,
    this.jwtToken,
    this.userRole,
    this.error,
  });

  AuthState copyWith({
    bool? isAuthenticated,
    bool? isLoading,
    String? jwtToken,
    String? userRole,
    String? error,
  }) {
    return AuthState(
      isAuthenticated: isAuthenticated ?? this.isAuthenticated,
      isLoading: isLoading ?? this.isLoading,
      jwtToken: jwtToken ?? this.jwtToken,
      userRole: userRole ?? this.userRole,
      error: error,
    );
  }
}

class AuthNotifier extends StateNotifier<AuthState> {
  final AuthRepository _repository;
  final SecureTokenStorage _storage;

  AuthNotifier(this._repository, this._storage) : super(AuthState()) {
    checkAutoLogin();
  }

  Future<void> checkAutoLogin() async {
    state = state.copyWith(isLoading: true);
    try {
      final startTime = DateTime.now();
      
      final jwt = await _storage.getJwt();
      final role = await _storage.getRole();
      
      final elapsed = DateTime.now().difference(startTime);
      if (elapsed.inMilliseconds < 2000) {
        await Future.delayed(Duration(milliseconds: 2000 - elapsed.inMilliseconds));
      }
      
      if (jwt != null && jwt.isNotEmpty) {
        state = state.copyWith(
          isAuthenticated: true,
          isLoading: false,
          jwtToken: jwt,
          userRole: role ?? 'employee', 
        );
      } else {
        state = state.copyWith(isLoading: false, isAuthenticated: false);
      }
    } catch (e) {
      // If secure storage fails (e.g. on web or due to platform issues), fail gracefully
      state = state.copyWith(isLoading: false, isAuthenticated: false);
    }
  }

  Future<bool> login(String email, String password) async {
    state = state.copyWith(isLoading: true, error: null);
    try {
      final response = await _repository.login(email, password);
      
      if (response.success && response.data != null) {
        final data = response.data!;
        final token = data['accessToken'];
        final refresh = data['refreshToken'];
        final role = data['user']?['role']?.toString().toLowerCase() ?? 'employee';

        await _storage.saveTokens(jwt: token, refresh: refresh, role: role);
        
        state = state.copyWith(
          isAuthenticated: true,
          isLoading: false,
          jwtToken: token,
          userRole: role,
        );
        return true;
      } else {
        state = state.copyWith(isLoading: false, error: response.message);
        return false;
      }
    } catch (e) {
      state = state.copyWith(isLoading: false, error: e.toString());
      return false;
    }
  }

  Future<void> logout() async {
    await _storage.clearTokens();
    state = AuthState(isAuthenticated: false);
  }

  Future<bool> refreshToken() async {
    final refresh = await _storage.getRefresh();
    if (refresh == null) {
      await logout();
      return false;
    }

    try {
      final response = await _repository.refresh(refresh);
      if (response.success && response.data != null) {
        final data = response.data!;
        final token = data['accessToken'];
        final newRefresh = data['refreshToken'];
        
        final role = state.userRole ?? 'employee';
        await _storage.saveTokens(jwt: token, refresh: newRefresh, role: role);
        
        state = state.copyWith(jwtToken: token);
        return true;
      }
    } catch (e) {
      // Refresh failed
    }
    await logout();
    return false;
  }
}
