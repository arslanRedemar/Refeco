import 'dart:convert';

import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../domain/entities/health_profile.dart';

part 'dri_provider.g.dart';

// ─────────────────────────────────────────────────────────────────────────────
// DRI 데이터 모델
// ─────────────────────────────────────────────────────────────────────────────

/// 개별 영양소 목표값.
///
/// [isMax] = true이면 상한선(초과 금지), false이면 권장 목표(이상 섭취 권장).
/// [isDiseaseAdjusted] = true이면 기본 DRI값이 질환 조건에 의해 수정됨.
class NutrientGoal {
  final String key;
  final String label;
  final double value;
  final String unit;
  final String type; // EER, RNI, AI, CDRR, MAX
  final bool isMax;
  final bool isDiseaseAdjusted;
  final String? adjustedReason; // 조정 이유 (예: '고혈압 나트륨 제한')

  const NutrientGoal({
    required this.key,
    required this.label,
    required this.value,
    required this.unit,
    required this.type,
    this.isMax = false,
    this.isDiseaseAdjusted = false,
    this.adjustedReason,
  });

  NutrientGoal copyWith({
    double? value,
    bool? isMax,
    bool? isDiseaseAdjusted,
    String? adjustedReason,
  }) {
    return NutrientGoal(
      key: key,
      label: label,
      value: value ?? this.value,
      unit: unit,
      type: type,
      isMax: isMax ?? this.isMax,
      isDiseaseAdjusted: isDiseaseAdjusted ?? this.isDiseaseAdjusted,
      adjustedReason: adjustedReason ?? this.adjustedReason,
    );
  }
}

/// 질환별 조정 메시지 모델.
class DiseaseNote {
  final String conditionKey;
  final String conditionLabel;
  final String note;
  final List<String> references;

  const DiseaseNote({
    required this.conditionKey,
    required this.conditionLabel,
    required this.note,
    required this.references,
  });
}

/// 개인화 DRI 결과.
///
/// [goals]: 질환 조정이 반영된 최종 목표값 목록.
/// [diseaseNotes]: 적용된 질환별 안내 문구 목록.
/// [hasAnyDiseaseAdjustment]: 하나 이상의 영양소가 질환에 의해 조정되었는지 여부.
class DriResult {
  final String ageGroupLabel;
  final List<NutrientGoal> goals;
  final List<DiseaseNote> diseaseNotes;

  const DriResult({
    required this.ageGroupLabel,
    required this.goals,
    required this.diseaseNotes,
  });

  /// 질환에 의해 조정된 목표가 하나 이상인지.
  bool get hasAnyDiseaseAdjustment => goals.any((g) => g.isDiseaseAdjusted);

  /// 질환 조정된 목표만 필터링.
  List<NutrientGoal> get adjustedGoals =>
      goals.where((g) => g.isDiseaseAdjusted).toList();

  // 하위 호환성을 위한 deprecated getter
  Map<String, dynamic> get diseaseAdjustments => {};
}

// ─────────────────────────────────────────────────────────────────────────────
// 원시 DRI 데이터 로딩
// ─────────────────────────────────────────────────────────────────────────────

@riverpod
Future<Map<String, dynamic>> driRawData(Ref ref) async {
  final jsonStr = await rootBundle.loadString('assets/data/korean_dri.json');
  return json.decode(jsonStr) as Map<String, dynamic>;
}

// ─────────────────────────────────────────────────────────────────────────────
// 질병 가이드라인 원시 데이터
// ─────────────────────────────────────────────────────────────────────────────

@riverpod
Future<List<dynamic>> diseaseGuidelinesRaw(Ref ref) async {
  final jsonStr =
      await rootBundle.loadString('assets/data/disease_diet_guidelines.json');
  return json.decode(jsonStr) as List<dynamic>;
}

// ─────────────────────────────────────────────────────────────────────────────
// 개인화 DRI 계산 (질환 조정 포함)
// ─────────────────────────────────────────────────────────────────────────────

@riverpod
Future<DriResult?> personalizedDri(Ref ref, HealthProfile profile) async {
  final raw = await ref.watch(driRawDataProvider.future);

  final ageGroups = (raw['ageGroups'] as List<dynamic>?) ?? [];
  final nutrientMeta = (raw['nutrientMeta'] as Map<String, dynamic>?) ?? {};
  final diseaseAdjRaw =
      (raw['diseaseAdjustments'] as Map<String, dynamic>?) ?? {};

  // ── 연령 그룹 매핑 ───────────────────────────────────────────────────────
  Map<String, dynamic>? group;
  for (final g in ageGroups) {
    final min = g['minAge'] as int;
    final max = g['maxAge'] as int;
    if (profile.age >= min && profile.age <= max) {
      group = g as Map<String, dynamic>;
      break;
    }
  }
  if (group == null) return null;

  // ── 성별에 따라 데이터 선택 ──────────────────────────────────────────────
  final genderKey = profile.gender == 'female' ? 'female' : 'male';
  final data = group[genderKey] as Map<String, dynamic>;

  // ── 기본 영양소 목표 생성 ────────────────────────────────────────────────
  final baseGoals = <String, NutrientGoal>{};
  for (final entry in data.entries) {
    final meta = nutrientMeta[entry.key] as Map<String, dynamic>?;
    if (meta == null) continue;
    baseGoals[entry.key] = NutrientGoal(
      key: entry.key,
      label: meta['label'] as String,
      value: (entry.value as num).toDouble(),
      unit: meta['unit'] as String,
      type: meta['type'] as String,
      isMax: (meta['isMax'] as bool?) ?? false,
    );
  }

  // ── 질환별 DRI 조정 적용 ─────────────────────────────────────────────────
  final diseaseNotes = <DiseaseNote>[];
  final adjustedGoals = Map<String, NutrientGoal>.from(baseGoals);

  for (final condition in profile.healthConditions) {
    final adj = diseaseAdjRaw[condition] as Map<String, dynamic>?;
    if (adj == null) continue;

    final label = adj['label'] as String? ?? condition;
    final note = adj['note'] as String? ?? '';
    final refs = (adj['references'] as List<dynamic>?)
            ?.map((e) => e.toString())
            .toList() ??
        [];

    diseaseNotes.add(DiseaseNote(
      conditionKey: condition,
      conditionLabel: label,
      note: note,
      references: refs,
    ));

    // adjustedNutrients: 기존 nutrientMeta에 있는 키의 값을 직접 대체
    final adjNutrients =
        (adj['adjustedNutrients'] as Map<String, dynamic>?) ?? {};
    for (final kv in adjNutrients.entries) {
      final key = kv.key;
      final newVal = (kv.value as num).toDouble();
      if (adjustedGoals.containsKey(key)) {
        final existing = adjustedGoals[key]!;
        // 더 엄격한 값(isMax→작은 값, !isMax→큰 값) 선택
        final shouldOverride = existing.isMax
            ? newVal < existing.value
            : newVal < existing.value;
        if (shouldOverride) {
          adjustedGoals[key] = existing.copyWith(
            value: newVal,
            isDiseaseAdjusted: true,
            adjustedReason: '$label 기준 조정',
          );
        }
      }
    }

    // maxGoals: 상한선으로 추가되는 새 항목 (nutrientMeta에 없을 수 있음)
    final maxGoalsData = (adj['maxGoals'] as Map<String, dynamic>?) ?? {};
    for (final kv in maxGoalsData.entries) {
      final key = kv.key;
      final newVal = (kv.value as num).toDouble();

      if (adjustedGoals.containsKey(key)) {
        // 이미 있으면 더 엄격한 값 선택
        final existing = adjustedGoals[key]!;
        if (newVal < existing.value) {
          adjustedGoals[key] = existing.copyWith(
            value: newVal,
            isMax: true,
            isDiseaseAdjusted: true,
            adjustedReason: '$label 기준 상한',
          );
        }
      } else {
        // 새 상한 목표 추가 (UI에 표시용)
        final meta = _extraNutrientMeta[key];
        if (meta != null) {
          adjustedGoals[key] = NutrientGoal(
            key: key,
            label: meta['label']!,
            value: newVal,
            unit: meta['unit']!,
            type: 'MAX',
            isMax: true,
            isDiseaseAdjusted: true,
            adjustedReason: '$label 기준 상한',
          );
        }
      }
    }

    // minGoals: 최소 목표 상향 (빈혈 철분 등)
    final minGoalsData = (adj['minGoals'] as Map<String, dynamic>?) ?? {};
    for (final kv in minGoalsData.entries) {
      final key = kv.key;
      final newVal = (kv.value as num).toDouble();
      if (adjustedGoals.containsKey(key)) {
        final existing = adjustedGoals[key]!;
        if (newVal > existing.value && !existing.isMax) {
          adjustedGoals[key] = existing.copyWith(
            value: newVal,
            isDiseaseAdjusted: true,
            adjustedReason: '$label 기준 목표 상향',
          );
        }
      } else {
        final meta = _extraNutrientMeta[key];
        if (meta != null) {
          adjustedGoals[key] = NutrientGoal(
            key: key,
            label: meta['label']!,
            value: newVal,
            unit: meta['unit']!,
            type: 'MIN',
            isMax: false,
            isDiseaseAdjusted: true,
            adjustedReason: '$label 기준 목표 상향',
          );
        }
      }
    }

    // 빈혈: 철 권장섭취량 × multiplier 적용
    final ironMultiplier =
        (adj['adjustedNutrients']?['iron_rni_multiplier'] as num?)?.toDouble();
    if (ironMultiplier != null && adjustedGoals.containsKey('iron_rni_mg')) {
      final base = baseGoals['iron_rni_mg']!;
      final newVal = base.value * ironMultiplier;
      // 상한섭취량 45mg 초과하지 않도록 제한
      final capped = newVal > 45.0 ? 45.0 : newVal;
      adjustedGoals['iron_rni_mg'] = base.copyWith(
        value: capped,
        isDiseaseAdjusted: true,
        adjustedReason: '$label 철 섭취 목표 상향 (상한 45mg 이내)',
      );
    }

    // 신장질환: 체중 기반 단백질 제한
    if (condition == 'kidney_disease' &&
        profile.weightKg != null &&
        adjustedGoals.containsKey('protein_rni_g')) {
      final maxProteinPerKg =
          (adj['maxGoals']?['protein_max_g_per_kg'] as num?)?.toDouble() ??
              0.8;
      final maxProtein = profile.weightKg! * maxProteinPerKg;
      final existing = adjustedGoals['protein_rni_g']!;
      if (maxProtein < existing.value) {
        adjustedGoals['protein_rni_g'] = existing.copyWith(
          value: maxProtein,
          isMax: true,
          isDiseaseAdjusted: true,
          adjustedReason:
              '$label 체중 기반 단백질 제한 (${maxProteinPerKg}g/kg × ${profile.weightKg!.toStringAsFixed(0)}kg)',
        );
      }
    }
  }

  return DriResult(
    ageGroupLabel: group['label'] as String,
    goals: adjustedGoals.values.toList(),
    diseaseNotes: diseaseNotes,
  );
}

/// nutrientMeta에 없는 질환별 추가 영양소 메타 정보.
const _extraNutrientMeta = <String, Map<String, String>>{
  'sugar_max_g': {'label': '단순당', 'unit': 'g'},
  'saturatedFat_max_g': {'label': '포화지방', 'unit': 'g'},
  'cholesterol_max_mg': {'label': '콜레스테롤', 'unit': 'mg'},
  'transFat_max_g': {'label': '트랜스지방', 'unit': 'g'},
  'phosphorus_max_mg': {'label': '인(P)', 'unit': 'mg'},
  'vitaminC_min_mg': {'label': '비타민C', 'unit': 'mg'},
};

// ─────────────────────────────────────────────────────────────────────────────
// 질환 조건에 해당하는 식이 가이드라인 조회
// ─────────────────────────────────────────────────────────────────────────────

/// health condition key → 가이드라인 disease 이름 매핑
const _conditionToDiseaseMap = <String, String>{
  'hypertension': '심혈관질환',
  'diabetes': '당뇨병',
  'hyperlipidemia': '심혈관질환',
  'kidney_disease': '신장질환',
  'anemia': '빈혈',
};

@riverpod
Future<List<Map<String, dynamic>>> diseaseGuidelinesForProfile(
    Ref ref, HealthProfile profile) async {
  final all = await ref.watch(diseaseGuidelinesRawProvider.future);
  if (profile.healthConditions.isEmpty) return [];

  final targetDiseases = profile.healthConditions
      .map((c) => _conditionToDiseaseMap[c])
      .whereType<String>()
      .toSet();

  return (all as List<dynamic>)
      .whereType<Map<String, dynamic>>()
      .where((item) => targetDiseases.contains(item['disease']))
      .toList();
}
