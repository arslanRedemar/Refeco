import 'package:drift/drift.dart';
import 'package:flutter/foundation.dart';

import '../../../../database/app_database.dart' as db;
import '../../../../database/daos/health_profile_dao.dart';
import '../../domain/entities/health_profile.dart' as domain;
import '../../domain/repositories/health_profile_repository.dart';

const _tag = '[ReFeco][HealthProfile]';

class HealthProfileRepositoryImpl implements HealthProfileRepository {
  final HealthProfileDao _dao;

  HealthProfileRepositoryImpl(this._dao);

  @override
  Future<domain.HealthProfileWithRestrictions?> getActiveProfile() async {
    final result = await _dao.getActiveProfileWithRestrictions();
    if (result == null) return null;
    return domain.HealthProfileWithRestrictions(
      profile: _mapProfile(result.profile),
      restrictions: result.restrictions
          .map((r) => _mapRestriction(r))
          .toList(),
    );
  }

  @override
  Stream<domain.HealthProfile?> watchActiveProfile() {
    return _dao.watchActiveProfile().map(
        (p) => p != null ? _mapProfile(p) : null);
  }

  @override
  Future<void> saveProfile(domain.HealthProfile profile) async {
    try {
      // Determine insert vs. update by checking whether this specific profile
      // ID already exists, rather than checking for the active profile.
      final existing = await _dao.getProfileById(profile.id);
      if (existing == null) {
        await _dao.insertProfile(db.HealthProfilesTableCompanion(
          id: Value(profile.id),
          name: Value(profile.name),
          age: Value(profile.age),
          gender: Value(profile.gender),
          weightKg: Value(profile.weightKg),
          heightCm: Value(profile.heightCm),
          activityLevel: Value(profile.activityLevel),
          healthConditions: Value(profile.healthConditions.toString()),
          dietaryPreferences:
              Value(profile.dietaryPreferences.toString()),
          allergies: Value(profile.allergies.toString()),
          isActive: Value(profile.isActive),
          updatedAt: Value(DateTime.now()),
        ));
        debugPrint('$_tag ✓ saveProfile (insert): id=${profile.id} name="${profile.name}"');
      } else {
        await _dao.updateProfile(db.HealthProfilesTableData(
          id: profile.id,
          name: profile.name,
          age: profile.age,
          gender: profile.gender,
          weightKg: profile.weightKg,
          heightCm: profile.heightCm,
          activityLevel: profile.activityLevel,
          healthConditions: profile.healthConditions.toString(),
          dietaryPreferences: profile.dietaryPreferences.toString(),
          allergies: profile.allergies.toString(),
          isActive: profile.isActive,
          updatedAt: DateTime.now(),
        ));
        debugPrint('$_tag ✓ saveProfile (update): id=${profile.id} name="${profile.name}"');
      }
    } catch (e) {
      debugPrint('$_tag ✗ saveProfile failed: id=${profile.id} $e');
      rethrow;
    }
  }

  @override
  Future<void> addRestriction(
      domain.HealthRestriction restriction) async {
    try {
      await _dao.insertRestriction(db.HealthRestrictionsTableCompanion(
        id: Value(restriction.id),
        healthProfileId: Value(restriction.healthProfileId),
        nutrientKey: Value(restriction.nutrientKey),
        maxValue: Value(restriction.maxDailyValue),
        unit: Value(restriction.unit),
        reason: Value(restriction.reason),
        isEnabled: Value(restriction.isEnabled),
      ));
      debugPrint('$_tag ✓ addRestriction: id=${restriction.id} nutrient=${restriction.nutrientKey}');
    } catch (e) {
      debugPrint('$_tag ✗ addRestriction failed: id=${restriction.id} $e');
      rethrow;
    }
  }

  @override
  Future<void> updateRestriction(
      domain.HealthRestriction restriction) async {
    try {
      await _dao.updateRestriction(db.HealthRestrictionsTableData(
        id: restriction.id,
        healthProfileId: restriction.healthProfileId,
        nutrientKey: restriction.nutrientKey,
        maxValue: restriction.maxDailyValue,
        unit: restriction.unit,
        reason: restriction.reason,
        isEnabled: restriction.isEnabled,
      ));
      debugPrint('$_tag ✓ updateRestriction: id=${restriction.id} enabled=${restriction.isEnabled}');
    } catch (e) {
      debugPrint('$_tag ✗ updateRestriction failed: id=${restriction.id} $e');
      rethrow;
    }
  }

  @override
  Future<void> deleteRestriction(String id) async {
    try {
      await _dao.deleteRestriction(id);
      debugPrint('$_tag ✓ deleteRestriction: id=$id');
    } catch (e) {
      debugPrint('$_tag ✗ deleteRestriction failed: id=$id $e');
      rethrow;
    }
  }

  @override
  Future<void> deleteAllRestrictions(String profileId) async {
    try {
      await _dao.deleteRestrictionsByProfileId(profileId);
      debugPrint('$_tag ✓ deleteAllRestrictions: profileId=$profileId');
    } catch (e) {
      debugPrint('$_tag ✗ deleteAllRestrictions failed: profileId=$profileId $e');
      rethrow;
    }
  }

  @override
  Future<List<domain.HealthRestriction>> getRestrictions(
      String profileId) async {
    final restrictions =
        await _dao.getRestrictionsByProfileId(profileId);
    return restrictions.map(_mapRestriction).toList();
  }

  @override
  Future<List<domain.HealthRestriction>> getAllRestrictions(
      String profileId) async {
    final restrictions =
        await _dao.getAllRestrictionsByProfileId(profileId);
    return restrictions.map(_mapRestriction).toList();
  }

  @override
  Future<void> deleteProfile(String id) async {
    try {
      await _dao.deleteRestrictionsByProfileId(id);
      await _dao.deleteProfile(id);
      debugPrint('$_tag ✓ deleteProfile: id=$id');
    } catch (e) {
      debugPrint('$_tag ✗ deleteProfile failed: id=$id $e');
      rethrow;
    }
  }

  @override
  Future<List<domain.HealthProfile>> getAllProfiles() async {
    final profiles = await _dao.getAllProfiles();
    return profiles.map(_mapProfile).toList();
  }

  @override
  Future<void> setActiveProfile(String profileId) async {
    try {
      await _dao.setActiveProfile(profileId);
      debugPrint('$_tag ✓ setActiveProfile: id=$profileId');
    } catch (e) {
      debugPrint('$_tag ✗ setActiveProfile failed: id=$profileId $e');
      rethrow;
    }
  }

  domain.HealthProfile _mapProfile(db.HealthProfilesTableData p) {
    List<String> parseList(String raw) {
      try {
        final trimmed =
            raw.replaceAll('[', '').replaceAll(']', '').trim();
        if (trimmed.isEmpty) return [];
        return trimmed.split(',').map((s) => s.trim()).toList();
      } catch (_) {
        return [];
      }
    }

    return domain.HealthProfile(
      id: p.id,
      name: p.name,
      age: p.age,
      gender: p.gender,
      weightKg: p.weightKg,
      heightCm: p.heightCm,
      activityLevel: p.activityLevel,
      healthConditions: parseList(p.healthConditions),
      dietaryPreferences: parseList(p.dietaryPreferences),
      allergies: parseList(p.allergies),
      isActive: p.isActive,
      updatedAt: p.updatedAt,
    );
  }

  domain.HealthRestriction _mapRestriction(db.HealthRestrictionsTableData r) {
    return domain.HealthRestriction(
      id: r.id,
      healthProfileId: r.healthProfileId,
      nutrientKey: r.nutrientKey,
      maxDailyValue: r.maxValue,
      unit: r.unit,
      reason: r.reason,
      isEnabled: r.isEnabled,
    );
  }
}
