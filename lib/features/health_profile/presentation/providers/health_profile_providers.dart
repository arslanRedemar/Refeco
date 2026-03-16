import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../../core/providers/core_providers.dart';
import '../../data/repositories/health_profile_repository_impl.dart';
import '../../domain/entities/health_profile.dart';
import '../../domain/repositories/health_profile_repository.dart';

part 'health_profile_providers.g.dart';

@riverpod
HealthProfileRepository healthProfileRepository(Ref ref) {
  final db = ref.watch(appDatabaseProvider);
  return HealthProfileRepositoryImpl(db.healthProfileDao);
}

@riverpod
Future<HealthProfileWithRestrictions?> activeHealthProfile(Ref ref) {
  final repo = ref.watch(healthProfileRepositoryProvider);
  return repo.getActiveProfile();
}

@riverpod
Future<List<HealthRestriction>> allRestrictions(Ref ref) async {
  final profileAsync = await ref.watch(activeHealthProfileProvider.future);
  if (profileAsync == null) return [];
  final repo = ref.watch(healthProfileRepositoryProvider);
  return repo.getAllRestrictions(profileAsync.profile.id);
}

@riverpod
Future<List<HealthProfile>> allProfiles(Ref ref) {
  final repo = ref.watch(healthProfileRepositoryProvider);
  return repo.getAllProfiles();
}

@riverpod
class HealthProfileNotifier extends _$HealthProfileNotifier {
  @override
  void build() {}

  Future<void> saveProfile(HealthProfile profile) async {
    final repo = ref.read(healthProfileRepositoryProvider);
    await repo.saveProfile(profile);
    // If there is no active profile after saving (e.g. a newly created profile
    // was stored with isActive=false), automatically activate it so the user
    // immediately sees their profile instead of the empty-state screen.
    final active = await repo.getActiveProfile();
    if (active == null) {
      await repo.setActiveProfile(profile.id);
    }
    ref.invalidate(activeHealthProfileProvider);
    ref.invalidate(allProfilesProvider);
  }

  Future<void> addRestriction(HealthRestriction restriction) async {
    final repo = ref.read(healthProfileRepositoryProvider);
    await repo.addRestriction(restriction);
    ref.invalidate(activeHealthProfileProvider);
  }

  Future<void> updateRestriction(HealthRestriction restriction) async {
    final repo = ref.read(healthProfileRepositoryProvider);
    await repo.updateRestriction(restriction);
    ref.invalidate(activeHealthProfileProvider);
    ref.invalidate(allRestrictionsProvider);
  }

  Future<void> deleteRestriction(String id) async {
    final repo = ref.read(healthProfileRepositoryProvider);
    await repo.deleteRestriction(id);
    ref.invalidate(activeHealthProfileProvider);
    ref.invalidate(allRestrictionsProvider);
  }

  Future<void> deleteProfile(String id) async {
    final repo = ref.read(healthProfileRepositoryProvider);
    await repo.deleteProfile(id);
    ref.invalidate(activeHealthProfileProvider);
    ref.invalidate(allRestrictionsProvider);
    ref.invalidate(allProfilesProvider);
  }

  Future<void> setActiveProfile(String profileId) async {
    final repo = ref.read(healthProfileRepositoryProvider);
    await repo.setActiveProfile(profileId);
    ref.invalidate(activeHealthProfileProvider);
    ref.invalidate(allRestrictionsProvider);
    ref.invalidate(allProfilesProvider);
  }

  /// 건강 상태별 영양 제한을 자동으로 설정한다.
  ///
  /// 복합 질환이 있을 때 동일 영양소는 더 엄격한 값으로 통합된다.
  /// 예: 고혈압(나트륨 ≤1,500mg) + 신장질환(나트륨 ≤2,000mg) → 1,500mg.
  ///
  /// 2025 한국인 영양소 섭취기준(KDRI) 및 각 학회 진료지침 기반.
  Future<void> applyHealthConditionRestrictions(
    String profileId,
    List<String> healthConditions, {
    double? weightKg, // 신장질환 단백질 체중 기반 계산에 활용
  }) async {
    final repo = ref.read(healthProfileRepositoryProvider);
    await repo.deleteAllRestrictions(profileId);

    // 영양소 키 → {max, unit, reason} 누적 맵 (더 엄격한 값으로 갱신)
    final merged = <String, Map<String, dynamic>>{};

    void addOrStricter(String key, double max, String unit, String reason) {
      if (!merged.containsKey(key) || max < (merged[key]!['max'] as double)) {
        merged[key] = {'max': max, 'unit': unit, 'reason': reason};
      }
    }

    for (final condition in healthConditions) {
      switch (condition) {
        case 'hypertension':
          // 2025 KDRI: 고혈압 나트륨 목표섭취량 1,500mg/일
          addOrStricter('sodium', 1500.0, 'mg', '고혈압 (2025 KDRI)');

        case 'diabetes':
          // 대한당뇨병학회: 단순당 50g 이하, 포화지방 15g 이하
          addOrStricter('sugar', 50.0, 'g', '당뇨 (대한당뇨병학회)');
          addOrStricter('saturatedFat', 15.0, 'g', '당뇨 (포화지방 제한)');
          // 탄수화물 에너지비율 55%: 성인 평균 2,000kcal 기준 ≈275g
          addOrStricter('carbohydrates', 275.0, 'g', '당뇨 (탄수화물 55% 이하)');

        case 'hyperlipidemia':
          // 한국지질동맥경화학회: 포화지방 <7% 에너지, 콜레스테롤 <200mg, 트랜스지방 <2g
          addOrStricter('saturatedFat', 15.0, 'g', '고지혈증 (포화지방 7% 미만)');
          addOrStricter('cholesterol', 200.0, 'mg', '고지혈증 (콜레스테롤 200mg 이하)');
          addOrStricter('transFat', 2.0, 'g', '고지혈증 (트랜스지방 2g 이하)');

        case 'kidney_disease':
          // 2025 KDRI: 나트륨 ≤2,000mg, 칼륨 ≤2,000mg, 인 ≤800mg
          addOrStricter('sodium', 2000.0, 'mg', '신장질환 (나트륨 제한)');
          addOrStricter('potassium', 2000.0, 'mg', '신장질환 (칼륨 제한)');
          addOrStricter('phosphorus', 800.0, 'mg', '신장질환 (인 제한)');
          // 단백질: 체중 기반 0.8g/kg 또는 기본 50g
          final proteinMax = weightKg != null ? weightKg * 0.8 : 50.0;
          addOrStricter(
            'protein',
            proteinMax,
            'g',
            weightKg != null
                ? '신장질환 (0.8g/kg × ${weightKg.toStringAsFixed(0)}kg)'
                : '신장질환 (단백질 제한)',
          );

        case 'anemia':
          // 빈혈: 식사 철 상한섭취량 45mg 이내 (치료 목적 철분제는 별도)
          addOrStricter('iron', 45.0, 'mg', '빈혈 (식사 철 상한섭취량 기준)');
      }
    }

    for (final kv in merged.entries) {
      await repo.addRestriction(HealthRestriction(
        id: '${profileId}_${kv.key}',
        healthProfileId: profileId,
        nutrientKey: kv.key,
        maxDailyValue: kv.value['max'] as double,
        unit: kv.value['unit'] as String,
        reason: kv.value['reason'] as String,
      ));
    }
    ref.invalidate(activeHealthProfileProvider);
  }
}
