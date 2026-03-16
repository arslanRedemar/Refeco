import 'package:freezed_annotation/freezed_annotation.dart';

part 'health_profile.freezed.dart';

@freezed
class HealthProfile with _$HealthProfile {
  const factory HealthProfile({
    required String id,
    required String name,
    @Default(30) int age,
    @Default('unknown') String gender,
    double? weightKg,
    double? heightCm,
    @Default('moderate') String activityLevel,
    @Default([]) List<String> healthConditions,
    @Default([]) List<String> dietaryPreferences,
    @Default([]) List<String> allergies,
    @Default(true) bool isActive,
    required DateTime updatedAt,
  }) = _HealthProfile;

  const HealthProfile._();

  double? get bmi {
    if (weightKg == null || heightCm == null || heightCm == 0) return null;
    final heightM = heightCm! / 100;
    return weightKg! / (heightM * heightM);
  }

  String get activityLevelLabel {
    switch (activityLevel) {
      case 'sedentary':
        return '비활동적';
      case 'light':
        return '가벼운 활동';
      case 'moderate':
        return '보통 활동';
      case 'active':
        return '활발한 활동';
      case 'very_active':
        return '매우 활발';
      default:
        return activityLevel;
    }
  }
}

@freezed
class HealthRestriction with _$HealthRestriction {
  const factory HealthRestriction({
    required String id,
    required String healthProfileId,
    required String nutrientKey,
    required double maxDailyValue,
    required String unit,
    String? reason,
    @Default(true) bool isEnabled,
  }) = _HealthRestriction;
}

class HealthProfileWithRestrictions {
  final HealthProfile profile;
  final List<HealthRestriction> restrictions;

  const HealthProfileWithRestrictions({
    required this.profile,
    required this.restrictions,
  });
}
