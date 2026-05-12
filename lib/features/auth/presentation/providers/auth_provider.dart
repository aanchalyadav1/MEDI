import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:medipulse_ai/core/network/api_exception.dart';
import 'package:medipulse_ai/features/auth/data/repositories/auth_repository_impl.dart';
import 'package:medipulse_ai/features/auth/domain/entities/user.dart';
import 'package:medipulse_ai/features/auth/domain/usecases/get_current_user_usecase.dart';
import 'package:medipulse_ai/features/auth/domain/usecases/login_usecase.dart';
import 'package:medipulse_ai/features/auth/domain/usecases/logout_usecase.dart';
import 'package:medipulse_ai/features/auth/domain/usecases/register_usecase.dart';
import 'package:medipulse_ai/features/auth/presentation/providers/auth_state.dart';

// Repository Provider
final authRepositoryProvider = Provider<AuthRepositoryImpl>((ref) {
  throw UnimplementedError('AuthRepository must be initialized in main.dart');
});

// Use Case Providers
final loginUseCaseProvider = Provider<LoginUseCase>((ref) {
  final repository = ref.watch(authRepositoryProvider);
  return LoginUseCase(repository);
});

final registerUseCaseProvider = Provider<RegisterUseCase>((ref) {
  final repository = ref.watch(authRepositoryProvider);
  return RegisterUseCase(repository);
});

final logoutUseCaseProvider = Provider<LogoutUseCase>((ref) {
  final repository = ref.watch(authRepositoryProvider);
  return LogoutUseCase(repository);
});

final getCurrentUserUseCaseProvider = Provider<GetCurrentUserUseCase>((ref) {
  final repository = ref.watch(authRepositoryProvider);
  return GetCurrentUserUseCase(repository);
});

// Auth State Provider
class AuthNotifier extends StateNotifier<AuthState> {

  AuthNotifier({
    required LoginUseCase loginUseCase,
    required RegisterUseCase registerUseCase,
    required LogoutUseCase logoutUseCase,
    required GetCurrentUserUseCase getCurrentUserUseCase,
  })  : _loginUseCase = loginUseCase,
        _registerUseCase = registerUseCase,
        _logoutUseCase = logoutUseCase,
        _getCurrentUserUseCase = getCurrentUserUseCase,
        super(const AuthState.initial()) {
    _initAuth();
  }
  final LoginUseCase _loginUseCase;
  final RegisterUseCase _registerUseCase;
  final LogoutUseCase _logoutUseCase;
  final GetCurrentUserUseCase _getCurrentUserUseCase;

  Future<void> _initAuth() async {
    state = const AuthState.loading();
    final result = await _getCurrentUserUseCase();
    result.fold(
      (error) => state = const AuthState.unauthenticated(),
      (user) => state = AuthState.authenticated(user),
    );
  }

  Future<void> loginWithEmail({
    required String email,
    required String password,
  }) async {
    state = const AuthState.loading();
    final result = await _loginUseCase(
      email: email,
      password: password,
    );
    result.fold(
      (error) => state = AuthState.error(error.message),
      (user) => state = AuthState.authenticated(user),
    );
  }

  Future<void> registerWithEmail({
    required String email,
    required String password,
    required String fullName,
    required String role,
  }) async {
    state = const AuthState.loading();
    final result = await _registerUseCase(
      email: email,
      password: password,
      fullName: fullName,
      role: role,
    );
    result.fold(
      (error) => state = AuthState.error(error.message),
      (user) => state = AuthState.authenticated(user),
    );
  }

  Future<void> logout() async {
    state = const AuthState.loading();
    final result = await _logoutUseCase();
    result.fold(
      (error) => state = AuthState.error(error.message),
      (_) => state = const AuthState.unauthenticated(),
    );
  }

  void clearError() {
    if (state.hasError) {
      state = const AuthState.initial();
    }
  }
}

final authProvider = StateNotifierProvider<AuthNotifier, AuthState>((ref) {
  final loginUseCase = ref.watch(loginUseCaseProvider);
  final registerUseCase = ref.watch(registerUseCaseProvider);
  final logoutUseCase = ref.watch(logoutUseCaseProvider);
  final getCurrentUserUseCase = ref.watch(getCurrentUserUseCaseProvider);

  return AuthNotifier(
    loginUseCase: loginUseCase,
    registerUseCase: registerUseCase,
    logoutUseCase: logoutUseCase,
    getCurrentUserUseCase: getCurrentUserUseCase,
  );
});

// User Provider
final userProvider = Provider<User?>((ref) {
  final authState = ref.watch(authProvider);
  return authState.user;
});

// Is Authenticated Provider
final isAuthenticatedProvider = Provider<bool>((ref) {
  final authState = ref.watch(authProvider);
  return authState.isAuthenticated;
});
