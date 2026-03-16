import 'package:drift/drift.dart';

/// Drift table definition for app users.
///
/// Stores authentication credentials and profile display data.
/// Passwords are never stored in plain text — only the SHA-256 hash.
class UsersTable extends Table {
  /// Unique user identifier (UUID v4 for local, Firebase UID when migrated).
  TextColumn get id => text()();

  /// User's email address — used as the login key and must be unique.
  TextColumn get email => text().unique()();

  /// SHA-256 hash of the user's password.
  TextColumn get passwordHash => text()();

  /// Display name chosen by the user.
  TextColumn get name => text()();

  /// Timestamp when the account was created.
  DateTimeColumn get createdAt => dateTime().withDefault(currentDateAndTime)();

  @override
  Set<Column> get primaryKey => {id};
}
