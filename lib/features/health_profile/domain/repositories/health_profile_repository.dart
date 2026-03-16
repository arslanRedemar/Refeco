import '../entities/health_profile.dart';

abstract interface class HealthProfileRepository {
  Future<HealthProfileWithRestrictions?> getActiveProfile();
  Stream<HealthProfile?> watchActiveProfile();
  Future<void> saveProfile(HealthProfile profile);
  Future<void> addRestriction(HealthRestriction restriction);
  Future<void> updateRestriction(HealthRestriction restriction);
  Future<void> deleteRestriction(String id);
  Future<void> deleteAllRestrictions(String profileId);
  Future<List<HealthRestriction>> getRestrictions(String profileId);
  Future<List<HealthRestriction>> getAllRestrictions(String profileId);
  Future<void> deleteProfile(String id);

  /// Returns all profiles (both active and inactive).
  Future<List<HealthProfile>> getAllProfiles();

  /// Deactivates all profiles and activates the profile with [profileId].
  Future<void> setActiveProfile(String profileId);
}
