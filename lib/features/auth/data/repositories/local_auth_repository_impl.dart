import 'dart:convert';

import 'package:crypto/crypto.dart';
import 'package:drift/drift.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:uuid/uuid.dart';

import '../../../../database/app_database.dart';
import '../../domain/entities/app_user.dart';
import '../../domain/repositories/auth_repository.dart';

/// Local implementation of [AuthRepository] backed by Drift (SQLite)
/// and SharedPreferences for session persistence.
///
/// Password security: all passwords are hashed with SHA-256 before
/// storage. The plain-text password is never persisted.
///
/// Session management: after a successful sign-in or sign-up the user
/// ID is stored in SharedPreferences under [_sessionKey]. On the next
/// app launch [currentUser] reads this key and restores the session.
///
/// Replacement path → Firebase: swap this class for a
/// FirebaseAuthRepositoryImpl registered in the same Riverpod provider.
/// No changes are required in the domain or presentation layers.
class LocalAuthRepositoryImpl implements AuthRepository {
  LocalAuthRepositoryImpl(this._db);

  final AppDatabase _db;

  /// SharedPreferences key that holds the current user's ID.
  static const _sessionKey = 'auth_user_id';

  // ---------------------------------------------------------------------------
  // Internal helpers
  // ---------------------------------------------------------------------------

  /// Returns the SHA-256 hex digest of [password].
  String _hashPassword(String password) {
    final bytes = utf8.encode(password);
    return sha256.convert(bytes).toString();
  }

  /// Maps a database row to the [AppUser] domain entity.
  AppUser _fromRow(UsersTableData row) => AppUser(
        id: row.id,
        email: row.email,
        name: row.name,
        createdAt: row.createdAt,
      );

  // ---------------------------------------------------------------------------
  // AuthRepository implementation
  // ---------------------------------------------------------------------------

  @override
  Future<AppUser?> currentUser() async {
    final prefs = await SharedPreferences.getInstance();
    final userId = prefs.getString(_sessionKey);
    if (userId == null) return null;

    final row = await _db.userDao.findById(userId);
    return row == null ? null : _fromRow(row);
  }

  @override
  Future<AppUser> signUp({
    required String name,
    required String email,
    required String password,
  }) async {
    if (password.length < 8) {
      throw Exception('비밀번호는 8자 이상이어야 합니다.');
    }

    final existing = await _db.userDao.findByEmail(email);
    if (existing != null) {
      throw Exception('이미 사용 중인 이메일입니다.');
    }

    final id = const Uuid().v4();
    final now = DateTime.now();

    await _db.userDao.insertUser(
      UsersTableCompanion.insert(
        id: id,
        email: email,
        passwordHash: _hashPassword(password),
        name: name,
        createdAt: Value(now),
      ),
    );

    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_sessionKey, id);

    return AppUser(id: id, email: email, name: name, createdAt: now);
  }

  @override
  Future<AppUser> signIn({
    required String email,
    required String password,
  }) async {
    final row = await _db.userDao.findByEmail(email);
    if (row == null) {
      throw Exception('등록된 이메일이 없습니다.');
    }

    if (row.passwordHash != _hashPassword(password)) {
      throw Exception('비밀번호가 올바르지 않습니다.');
    }

    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_sessionKey, row.id);

    return _fromRow(row);
  }

  @override
  Future<void> signOut() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_sessionKey);
  }

  @override
  Future<AppUser> updateName({
    required String userId,
    required String name,
  }) async {
    await _db.userDao.updateUser(
      UsersTableCompanion(
        id: Value(userId),
        name: Value(name),
      ),
    );

    final row = await _db.userDao.findById(userId);
    if (row == null) {
      throw Exception('사용자를 찾을 수 없습니다.');
    }

    return _fromRow(row);
  }

  @override
  Future<void> changePassword({
    required String userId,
    required String currentPassword,
    required String newPassword,
  }) async {
    if (newPassword.length < 8) {
      throw Exception('비밀번호는 8자 이상이어야 합니다.');
    }

    final row = await _db.userDao.findById(userId);
    if (row == null || row.passwordHash != _hashPassword(currentPassword)) {
      throw Exception('현재 비밀번호가 올바르지 않습니다.');
    }

    await _db.userDao.updateUser(
      UsersTableCompanion(
        id: Value(userId),
        passwordHash: Value(_hashPassword(newPassword)),
      ),
    );
  }

  @override
  Future<void> deleteAccount({required String userId}) async {
    await _db.userDao.deleteUser(userId);

    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_sessionKey);
  }
}
