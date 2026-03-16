import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../../core/providers/core_providers.dart';
import '../../data/repositories/local_auth_repository_impl.dart';
import '../../domain/entities/app_user.dart';
import '../../domain/repositories/auth_repository.dart';

part 'auth_providers.g.dart';

// ---------------------------------------------------------------------------
// Repository provider
// ---------------------------------------------------------------------------

/// Provides the [AuthRepository] implementation.
///
/// To swap to Firebase Auth, replace [LocalAuthRepositoryImpl] with
/// FirebaseAuthRepositoryImpl here — no other files need changing.
@riverpod
AuthRepository authRepository(AuthRepositoryRef ref) {
  final db = ref.watch(appDatabaseProvider);
  return LocalAuthRepositoryImpl(db);
}

// ---------------------------------------------------------------------------
// Auth state
// ---------------------------------------------------------------------------

/// Represents all possible authentication states for the app.
sealed class AuthState {
  const AuthState();
}

/// The session check has not completed yet (e.g. awaiting SharedPreferences).
class AuthInitial extends AuthState {
  const AuthInitial();
}

/// A user is authenticated and available.
class AuthAuthenticated extends AuthState {
  const AuthAuthenticated(this.user);

  /// The currently signed-in user.
  final AppUser user;
}

/// No session exists — the user must sign in or register.
class AuthUnauthenticated extends AuthState {
  const AuthUnauthenticated();
}

// ---------------------------------------------------------------------------
// AuthNotifier
// ---------------------------------------------------------------------------

/// Manages the global authentication lifecycle.
///
/// - [build] restores the session from SharedPreferences on app start.
/// - All mutating methods ([signUp], [signIn], etc.) update [state]
///   so that the GoRouter redirect and UI rebuild automatically.
@riverpod
class AuthNotifier extends _$AuthNotifier {
  @override
  Future<AuthState> build() async {
    final repo = ref.watch(authRepositoryProvider);
    final user = await repo.currentUser();
    if (user != null) {
      return AuthAuthenticated(user);
    }
    return const AuthUnauthenticated();
  }

  /// Registers a new account and transitions to [AuthAuthenticated].
  ///
  /// Sets [state] to [AsyncLoading] during the operation so the UI can
  /// show a progress indicator and disable the submit button.
  Future<void> signUp({
    required String name,
    required String email,
    required String password,
  }) async {
    state = const AsyncLoading();
    state = await AsyncValue.guard(() async {
      final user = await ref.read(authRepositoryProvider).signUp(
            name: name,
            email: email,
            password: password,
          );
      return AuthAuthenticated(user);
    });
  }

  /// Signs in with existing credentials and transitions to [AuthAuthenticated].
  Future<void> signIn({
    required String email,
    required String password,
  }) async {
    state = const AsyncLoading();
    state = await AsyncValue.guard(() async {
      final user = await ref.read(authRepositoryProvider).signIn(
            email: email,
            password: password,
          );
      return AuthAuthenticated(user);
    });
  }

  /// Removes the session and transitions to [AuthUnauthenticated].
  Future<void> signOut() async {
    await ref.read(authRepositoryProvider).signOut();
    state = const AsyncData(AuthUnauthenticated());
  }

  /// Updates the display name and refreshes the in-memory user.
  Future<void> updateName(String name) async {
    final current = state.valueOrNull;
    if (current is! AuthAuthenticated) return;

    final updated = await ref.read(authRepositoryProvider).updateName(
          userId: current.user.id,
          name: name,
        );
    state = AsyncData(AuthAuthenticated(updated));
  }

  /// Verifies [currentPassword] and replaces it with [newPassword].
  ///
  /// Throws if [currentPassword] is incorrect or [newPassword] < 8 chars.
  Future<void> changePassword({
    required String currentPassword,
    required String newPassword,
  }) async {
    final current = state.valueOrNull;
    if (current is! AuthAuthenticated) return;

    await ref.read(authRepositoryProvider).changePassword(
          userId: current.user.id,
          currentPassword: currentPassword,
          newPassword: newPassword,
        );
  }

  /// Permanently deletes the account and transitions to [AuthUnauthenticated].
  Future<void> deleteAccount() async {
    final current = state.valueOrNull;
    if (current is! AuthAuthenticated) return;

    await ref.read(authRepositoryProvider).deleteAccount(
          userId: current.user.id,
        );
    state = const AsyncData(AuthUnauthenticated());
  }
}

// ---------------------------------------------------------------------------
// Derived providers
// ---------------------------------------------------------------------------

/// Returns the currently authenticated [AppUser], or null when signed out.
///
/// Derived from [authNotifierProvider] — UI widgets that only need the
/// user object should prefer this provider over watching the full notifier.
@riverpod
AppUser? currentUser(CurrentUserRef ref) {
  final authState = ref.watch(authNotifierProvider).valueOrNull;
  if (authState is AuthAuthenticated) return authState.user;
  return null;
}
