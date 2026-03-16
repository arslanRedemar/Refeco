import 'package:freezed_annotation/freezed_annotation.dart';

part 'app_user.freezed.dart';

/// Immutable domain entity representing an authenticated user.
///
/// Passwords are intentionally excluded from this entity — they are
/// managed exclusively at the data layer as a SHA-256 hash.
/// This design allows a future swap to Firebase Auth without touching
/// any domain or presentation code.
@freezed
class AppUser with _$AppUser {
  const factory AppUser({
    /// Unique identifier (UUID v4 locally; Firebase UID when migrated).
    required String id,

    /// Email address — serves as the login key.
    required String email,

    /// Display name chosen by the user.
    required String name,

    /// Timestamp when the account was created.
    required DateTime createdAt,
  }) = _AppUser;
}
