import 'package:drift/drift.dart';

import '../app_database.dart';
import '../tables/health_profiles_table.dart';
import '../tables/health_restrictions_table.dart';

part 'health_profile_dao.g.dart';

class HealthProfileWithRestrictions {
  final HealthProfilesTableData profile;
  final List<HealthRestrictionsTableData> restrictions;

  HealthProfileWithRestrictions({
    required this.profile,
    required this.restrictions,
  });
}

@DriftAccessor(tables: [HealthProfilesTable, HealthRestrictionsTable])
class HealthProfileDao extends DatabaseAccessor<AppDatabase>
    with _$HealthProfileDaoMixin {
  HealthProfileDao(super.db);

  Future<HealthProfilesTableData?> getActiveProfile() =>
      (select(healthProfilesTable)..where((t) => t.isActive.equals(true)))
          .getSingleOrNull();

  Stream<HealthProfilesTableData?> watchActiveProfile() =>
      (select(healthProfilesTable)..where((t) => t.isActive.equals(true)))
          .watchSingleOrNull();

  Future<List<HealthRestrictionsTableData>> getRestrictionsByProfileId(
          String profileId) =>
      (select(healthRestrictionsTable)
            ..where((t) => t.healthProfileId.equals(profileId))
            ..where((t) => t.isEnabled.equals(true)))
          .get();

  Stream<List<HealthRestrictionsTableData>> watchRestrictionsByProfileId(
          String profileId) =>
      (select(healthRestrictionsTable)
            ..where((t) => t.healthProfileId.equals(profileId))
            ..where((t) => t.isEnabled.equals(true)))
          .watch();

  Future<HealthProfileWithRestrictions?> getActiveProfileWithRestrictions() async {
    final profile = await getActiveProfile();
    if (profile == null) return null;

    final restrictions = await getRestrictionsByProfileId(profile.id);
    return HealthProfileWithRestrictions(
      profile: profile,
      restrictions: restrictions,
    );
  }

  Future<HealthProfilesTableData?> getProfileById(String id) =>
      (select(healthProfilesTable)..where((t) => t.id.equals(id)))
          .getSingleOrNull();

  Future<int> insertProfile(HealthProfilesTableCompanion companion) =>
      into(healthProfilesTable).insert(companion);

  Future<bool> updateProfile(HealthProfilesTableData profile) =>
      (update(healthProfilesTable)..where((t) => t.id.equals(profile.id)))
          .write(HealthProfilesTableCompanion(
            name: Value(profile.name),
            age: Value(profile.age),
            gender: Value(profile.gender),
            weightKg: Value(profile.weightKg),
            heightCm: Value(profile.heightCm),
            activityLevel: Value(profile.activityLevel),
            healthConditions: Value(profile.healthConditions),
            dietaryPreferences: Value(profile.dietaryPreferences),
            allergies: Value(profile.allergies),
            isActive: Value(profile.isActive),
            updatedAt: Value(profile.updatedAt),
          ))
          .then((n) => n > 0);

  Future<int> insertRestriction(
          HealthRestrictionsTableCompanion companion) =>
      into(healthRestrictionsTable).insert(companion);

  Future<bool> updateRestriction(HealthRestrictionsTableData restriction) =>
      (update(healthRestrictionsTable)..where((t) => t.id.equals(restriction.id)))
          .write(HealthRestrictionsTableCompanion(
            nutrientKey: Value(restriction.nutrientKey),
            maxValue: Value(restriction.maxValue),
            unit: Value(restriction.unit),
            reason: Value(restriction.reason),
            isEnabled: Value(restriction.isEnabled),
          ))
          .then((n) => n > 0);

  Future<int> deleteRestriction(String id) =>
      (delete(healthRestrictionsTable)..where((t) => t.id.equals(id))).go();

  Future<int> deleteRestrictionsByProfileId(String profileId) =>
      (delete(healthRestrictionsTable)
            ..where((t) => t.healthProfileId.equals(profileId)))
          .go();

  Future<List<HealthRestrictionsTableData>> getAllRestrictionsByProfileId(
          String profileId) =>
      (select(healthRestrictionsTable)
            ..where((t) => t.healthProfileId.equals(profileId)))
          .get();

  Future<int> deleteProfile(String id) =>
      (delete(healthProfilesTable)..where((t) => t.id.equals(id))).go();

  /// Returns all profiles ordered by name.
  Future<List<HealthProfilesTableData>> getAllProfiles() =>
      (select(healthProfilesTable)..orderBy([(t) => OrderingTerm(expression: t.name)])).get();

  /// Deactivates all profiles, then sets the given profile as active.
  Future<void> setActiveProfile(String profileId) async {
    await (update(healthProfilesTable)).write(
      const HealthProfilesTableCompanion(isActive: Value(false)),
    );
    await (update(healthProfilesTable)..where((t) => t.id.equals(profileId)))
        .write(const HealthProfilesTableCompanion(isActive: Value(true)));
  }
}
