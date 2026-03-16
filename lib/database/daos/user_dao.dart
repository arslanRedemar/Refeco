import 'package:drift/drift.dart';

import '../app_database.dart';
import '../tables/users_table.dart';

part 'user_dao.g.dart';

/// Data Access Object for the [UsersTable].
///
/// Provides CRUD operations for user records. All password logic
/// (hashing, comparison) is handled at the repository layer — this DAO
/// only persists and retrieves raw row data.
@DriftAccessor(tables: [UsersTable])
class UserDao extends DatabaseAccessor<AppDatabase> with _$UserDaoMixin {
  UserDao(super.db);

  /// Returns the user row matching [email], or null if not found.
  Future<UsersTableData?> findByEmail(String email) =>
      (select(usersTable)..where((t) => t.email.equals(email)))
          .getSingleOrNull();

  /// Returns the user row matching [id], or null if not found.
  Future<UsersTableData?> findById(String id) =>
      (select(usersTable)..where((t) => t.id.equals(id))).getSingleOrNull();

  /// Inserts a new user row. Throws if the email already exists
  /// (enforced by the UNIQUE constraint on the email column).
  Future<void> insertUser(UsersTableCompanion user) =>
      into(usersTable).insert(user);

  /// Updates the columns that are explicitly set in [user].
  /// Columns wrapped in [Value.absent()] are left unchanged.
  Future<void> updateUser(UsersTableCompanion user) =>
      (update(usersTable)..where((t) => t.id.equals(user.id.value))).write(user);

  /// Deletes the user row with the given [id].
  Future<void> deleteUser(String id) =>
      (delete(usersTable)..where((t) => t.id.equals(id))).go();
}
