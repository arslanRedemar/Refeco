import '../entities/app_user.dart';

/// Abstract interface for authentication operations.
///
/// Implementations:
/// - [LocalAuthRepositoryImpl] — current: Drift + SharedPreferences
/// - FirebaseAuthRepositoryImpl — future: Firebase Auth SDK
///
/// Domain and presentation layers depend only on this interface,
/// making the underlying auth provider completely swappable.
abstract interface class AuthRepository {
  /// Returns the currently authenticated user, or null if not signed in.
  ///
  /// Reads the persisted session (e.g. SharedPreferences) to restore
  /// the session across app restarts.
  Future<AppUser?> currentUser();

  /// Creates a new account and signs the user in immediately.
  ///
  /// Throws [Exception] with a human-readable message when:
  /// - [password] is shorter than 8 characters.
  /// - [email] is already registered.
  Future<AppUser> signUp({
    required String name,
    required String email,
    required String password,
  });

  /// Signs the user in with the given credentials.
  ///
  /// Throws [Exception] with a human-readable message when:
  /// - No account exists for [email].
  /// - [password] does not match the stored hash.
  Future<AppUser> signIn({
    required String email,
    required String password,
  });

  /// Signs the user out by removing the persisted session.
  Future<void> signOut();

  /// Updates the display name of the user identified by [userId].
  ///
  /// Returns the updated [AppUser].
  Future<AppUser> updateName({
    required String userId,
    required String name,
  });

  /// Changes the password for the user identified by [userId].
  ///
  /// Throws [Exception] when [currentPassword] does not match the
  /// stored hash, or when [newPassword] is shorter than 8 characters.
  Future<void> changePassword({
    required String userId,
    required String currentPassword,
    required String newPassword,
  });

  /// Permanently deletes the account and all associated local data.
  ///
  /// The caller is responsible for navigating away before or after
  /// this method completes.
  Future<void> deleteAccount({required String userId});
}
