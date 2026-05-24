import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_sign_in/google_sign_in.dart';
import '../../../core/models/models.dart';

// ─────────────────────────────────────────────────────────────────────────────
// AuthState — unchanged shape so every screen continues to compile
// ─────────────────────────────────────────────────────────────────────────────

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
      error: error, // always replace so callers can clear to null
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// AuthNotifier
// ─────────────────────────────────────────────────────────────────────────────

class AuthNotifier extends StateNotifier<AuthState> {
  AuthNotifier() : super(const AuthState()) {
    _restoreSession();
  }

  final _auth      = FirebaseAuth.instance;
  final _firestore = FirebaseFirestore.instance;
  final _google    = GoogleSignIn(
    clientId: '119346115396-emdqkt1mpnar3ihhp3bfkfsj1cjr2tms.apps.googleusercontent.com',
  );

  // ── Session restore ────────────────────────────────────────────────────────

  Future<void> _restoreSession() async {
    final current = _auth.currentUser;
    if (current != null) await _hydrateUser(current);
  }

  // ── Load user profile from Firestore ──────────────────────────────────────

  Future<void> _hydrateUser(User fbUser) async {
    try {
      final doc = await _firestore
          .collection('users')
          .doc(fbUser.uid)
          .get();

      final data      = doc.data() ?? {};
      final role      = data['role']      as String?       ?? 'student';
      final interests = List<String>.from(data['interests'] ?? []);
      final name      = fbUser.displayName ?? data['name'] as String? ?? '';

      state = state.copyWith(
        isAuthenticated: true,
        role: role,
        user: UserModel(
          id:        fbUser.uid,
          name:      name,
          email:     fbUser.email ?? '',
          role:      role,
          avatarUrl: fbUser.photoURL,
          interests: interests,
        ),
      );
    } catch (_) {
      // Firestore unavailable — still mark authenticated with basic info
      state = state.copyWith(
        isAuthenticated: true,
        user: UserModel(
          id:    fbUser.uid,
          name:  fbUser.displayName ?? '',
          email: fbUser.email ?? '',
          role:  state.role,
        ),
      );
    }
  }

  // ── Public API (same signatures as before) ─────────────────────────────────

  void selectRole(String role) => state = state.copyWith(role: role);

  Future<void> signIn({
    required String email,
    required String password,
  }) async {
    state = state.copyWith(isLoading: true, error: null);
    try {
      final cred = await _auth.signInWithEmailAndPassword(
        email:    email.trim(),
        password: password,
      );
      // Authenticate immediately so the user is never blocked by Firestore.
      // _hydrateUser will update role/interests in the background.
      state = state.copyWith(
        isLoading:       false,
        isAuthenticated: true,
        user: UserModel(
          id:    cred.user!.uid,
          name:  cred.user!.displayName ?? '',
          email: cred.user!.email ?? '',
          role:  state.role,
        ),
      );
      // Refresh role + interests from Firestore without blocking navigation.
      _hydrateUser(cred.user!).catchError((_) {});
    } on FirebaseAuthException catch (e) {
      state = state.copyWith(isLoading: false, error: _message(e.code));
    } catch (_) {
      state = state.copyWith(
          isLoading: false, error: 'Something went wrong. Please try again.');
    }
  }

  Future<void> register({
    required String name,
    required String email,
    required String password,
    required String role,
    required List<String> interests,
  }) async {
    state = state.copyWith(isLoading: true, error: null);
    try {
      final cred = await _auth.createUserWithEmailAndPassword(
        email:    email.trim(),
        password: password,
      );
      await cred.user!.updateDisplayName(name);

      // Authenticate immediately after Firebase Auth succeeds so the user
      // is never blocked by Firestore availability or security rules.
      state = state.copyWith(
        isLoading:       false,
        isAuthenticated: true,
        role:            role,
        user: UserModel(
          id:        cred.user!.uid,
          name:      name,
          email:     email.trim(),
          role:      role,
          interests: interests,
        ),
      );

      // Persist profile to Firestore best-effort — failure doesn't block login.
      _firestore.collection('users').doc(cred.user!.uid).set({
        'name':      name,
        'email':     email.trim(),
        'role':      role,
        'interests': interests,
        'createdAt': FieldValue.serverTimestamp(),
      }).catchError((_) {});
    } on FirebaseAuthException catch (e) {
      state = state.copyWith(isLoading: false, error: _message(e.code));
    } catch (_) {
      state = state.copyWith(
          isLoading: false, error: 'Something went wrong. Please try again.');
    }
  }

  Future<void> signInWithGoogle() async {
    state = state.copyWith(isLoading: true, error: null);
    try {
      final googleUser = await _google.signIn();
      if (googleUser == null) {
        // User cancelled the picker
        state = state.copyWith(isLoading: false);
        return;
      }
      final googleAuth = await googleUser.authentication;
      final credential = GoogleAuthProvider.credential(
        accessToken: googleAuth.accessToken,
        idToken:     googleAuth.idToken,
      );
      final cred = await _auth.signInWithCredential(credential);

      // Authenticate immediately after Firebase Auth succeeds.
      state = state.copyWith(
        isLoading:       false,
        isAuthenticated: true,
        user: UserModel(
          id:        cred.user!.uid,
          name:      cred.user!.displayName ?? '',
          email:     cred.user!.email ?? '',
          role:      state.role,
          avatarUrl: cred.user!.photoURL,
        ),
      );

      // Firestore profile creation + hydration run in background.
      _firestore.collection('users').doc(cred.user!.uid).get().then((doc) {
        if (!doc.exists) {
          _firestore.collection('users').doc(cred.user!.uid).set({
            'name':      cred.user!.displayName ?? '',
            'email':     cred.user!.email ?? '',
            'role':      state.role,
            'interests': <String>[],
            'createdAt': FieldValue.serverTimestamp(),
          }).catchError((_) {});
        }
        _hydrateUser(cred.user!).catchError((_) {});
      }).catchError((_) {});
    } on FirebaseAuthException catch (e) {
      state = state.copyWith(isLoading: false, error: _message(e.code));
    } catch (_) {
      state = state.copyWith(
          isLoading: false, error: 'Google sign-in failed. Please try again.');
    }
  }

  Future<void> signOut() async {
    await _auth.signOut();
    await _google.signOut();
    state = const AuthState();
  }

  // ── Error messages ──────────────────────────────────────────────────────────

  String _message(String code) {
    switch (code) {
      case 'user-not-found':
      case 'wrong-password':
      case 'invalid-credential':
        return 'Incorrect email or password.';
      case 'email-already-in-use':
        return 'An account with this email already exists.';
      case 'weak-password':
        return 'Password must be at least 6 characters.';
      case 'invalid-email':
        return 'Please enter a valid email address.';
      case 'too-many-requests':
        return 'Too many attempts. Please try again later.';
      case 'network-request-failed':
        return 'No internet connection.';
      default:
        return 'Authentication failed. Please try again.';
    }
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// Provider
// ─────────────────────────────────────────────────────────────────────────────

final authProvider = StateNotifierProvider<AuthNotifier, AuthState>(
  (ref) => AuthNotifier(),
);
