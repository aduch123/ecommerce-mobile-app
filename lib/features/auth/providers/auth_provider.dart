import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../data/auth_repository.dart';
import '../data/session_storage.dart';

enum AuthStatus { checking, loggedOut, loading, loggedIn, error }

class AuthState {
  final AuthStatus status;
  final String? token;
  final String? errorMessage;

  const AuthState({required this.status, this.token, this.errorMessage});

  const AuthState.checking() : this(status: AuthStatus.checking);
  const AuthState.loggedOut() : this(status: AuthStatus.loggedOut);
  const AuthState.loading() : this(status: AuthStatus.loading);
  AuthState.loggedIn(String token) : this(status: AuthStatus.loggedIn, token: token);
  AuthState.error(String message) : this(status: AuthStatus.error, errorMessage: message);
}

class AuthNotifier extends StateNotifier<AuthState> {
  final AuthRepository _repository;
  final SessionStorage _storage;

  AuthNotifier(this._repository, this._storage) : super(const AuthState.checking()) {
    _checkSession();
  }

  Future<void> _checkSession() async {
    final token = await _storage.getToken();
    state = token != null ? AuthState.loggedIn(token) : const AuthState.loggedOut();
  }

  Future<void> login(String username, String password) async {
    state = const AuthState.loading();
    try {
      final token = await _repository.login(username: username, password: password);
      await _storage.saveToken(token);
      state = AuthState.loggedIn(token);
    } catch (e) {
      state = AuthState.error('Invalid username or password');
    }
  }

  Future<void> logout() async {
    await _storage.clearToken();
    state = const AuthState.loggedOut();
  }
}

final authRepositoryProvider = Provider((ref) => AuthRepository());
final sessionStorageProvider = Provider((ref) => SessionStorage());

final authProvider = StateNotifierProvider<AuthNotifier, AuthState>((ref) {
  return AuthNotifier(ref.read(authRepositoryProvider), ref.read(sessionStorageProvider));
});