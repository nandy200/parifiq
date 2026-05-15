import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../core/models/models.dart';

class AuthState {
  final bool isAuthenticated;
  final UserModel? user;
  final String role; // 'student' | 'tutor'
  final bool isLoading;
  final String? error;

  const AuthState({
    this.isAuthenticated = false,
    this.user,
    this.role = 'student',
    this.isLoading = false,
    this.error,
  });

  AuthState copyWith({
    bool? isAuthenticated,
    UserModel? user,
    String? role,
    bool? isLoading,
    String? error,
  }) {
    return AuthState(
      isAuthenticated: isAuthenticated ?? this.isAuthenticated,
      user: user ?? this.user,
      role: role ?? this.role,
      isLoading: isLoading ?? this.isLoading,
      error: error,
    );
  }
}

class AuthNotifier extends StateNotifier<AuthState> {
  AuthNotifier() : super(const AuthState());

  void selectRole(String role) {
    state = state.copyWith(role: role);
  }

  Future<void> signIn({
    required String email,
    required String password,
  }) async {
    state = state.copyWith(isLoading: true, error: null);
    await Future.delayed(const Duration(milliseconds: 1200));
    // TODO: Replace with actual API call
    final user = UserModel(
      id: 'u1',
      name: 'Alex Johnson',
      email: email,
      role: state.role,
    );
    state = state.copyWith(
      isLoading: false,
      isAuthenticated: true,
      user: user,
    );
  }

  Future<void> register({
    required String name,
    required String email,
    required String password,
    required String role,
    required List<String> interests,
  }) async {
    state = state.copyWith(isLoading: true, error: null);
    await Future.delayed(const Duration(milliseconds: 1500));
    // TODO: Replace with actual API call
    final user = UserModel(
      id: 'u_new',
      name: name,
      email: email,
      role: role,
      interests: interests,
    );
    state = state.copyWith(
      isLoading: false,
      isAuthenticated: true,
      user: user,
      role: role,
    );
  }

  Future<void> signInWithGoogle() async {
    state = state.copyWith(isLoading: true, error: null);
    await Future.delayed(const Duration(milliseconds: 1000));
    // TODO: Replace with actual Google OAuth
    final user = UserModel(
      id: 'u_google',
      name: 'Alex Johnson',
      email: 'alex@gmail.com',
      role: state.role,
    );
    state = state.copyWith(
      isLoading: false,
      isAuthenticated: true,
      user: user,
    );
  }

  Future<void> signOut() async {
    state = const AuthState();
  }
}

final authProvider = StateNotifierProvider<AuthNotifier, AuthState>(
  (ref) => AuthNotifier(),
);
