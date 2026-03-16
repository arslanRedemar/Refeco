import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../../core/constants/nutrition_constants.dart';
import '../../../health_profile/presentation/providers/health_profile_providers.dart';
import '../../../nutrition/domain/entities/nutrition_report.dart';
import '../../../nutrition/presentation/providers/nutrition_providers.dart';

part 'meal_plan_evaluation_providers.g.dart';

// ─────────────────────────────────────────────────────────────────────────────
// 데이터 모델
// ─────────────────────────────────────────────────────────────────────────────

/// 개별 영양 제한 기준 대비 실제 섭취량 평가 결과.
class NutrientLimitResult {
  final String nutrientKey;
  final String label;
  final double actual;
  final double limit;
  final String unit;

  /// 상한을 초과했으면 true.
  final bool isOver;

  /// 제한 이유 (예: '고혈압 (2025 KDRI)').
  final String? reason;

  const NutrientLimitResult({
    required this.nutrientKey,
    required this.label,
    required this.actual,
    required this.limit,
    required this.unit,
    required this.isOver,
    this.reason,
  });

  /// 실제/제한 비율 (1.0 = 100%).
  double get ratio => limit > 0 ? actual / limit : 0;
}

/// 하루 식단 영양 평가 결과.
///
/// [report]: 해당 날짜의 영양 섭취 합산 (식사 없으면 null).
/// [limitResults]: 활성화된 건강 제한 기준 평가 결과 목록 (초과 순 정렬).
class DayNutritionEvaluation {
  final NutritionReport? report;
  final List<NutrientLimitResult> limitResults;

  const DayNutritionEvaluation({
    required this.report,
    required this.limitResults,
  });

  /// 초과된 제한 기준이 하나라도 있는지.
  bool get hasViolations => limitResults.any((r) => r.isOver);

  /// 초과된 항목 목록.
  List<NutrientLimitResult> get violations =>
      limitResults.where((r) => r.isOver).toList();

  /// 기준을 충족한 항목 목록.
  List<NutrientLimitResult> get passed =>
      limitResults.where((r) => !r.isOver).toList();
}

// ─────────────────────────────────────────────────────────────────────────────
// 평가 프로바이더
// ─────────────────────────────────────────────────────────────────────────────

/// [date] 날의 식단이 건강 프로필 영양 제한 기준을 얼마나 충족하는지 평가한다.
///
/// 내부적으로 [nutritionByDateProvider]로 식단 영양량을 합산하고,
/// [allRestrictionsProvider]의 활성 제한 기준과 비교해 결과를 반환한다.
///
/// 식사 데이터가 없거나 활성 제한이 없으면 빈 [DayNutritionEvaluation]을 반환한다.
@riverpod
Future<DayNutritionEvaluation> mealPlanDayEvaluation(
  Ref ref,
  DateTime date,
) async {
  final report = await ref.watch(nutritionByDateProvider(date).future);
  final restrictions = await ref.watch(allRestrictionsProvider.future);

  if (report == null) {
    return DayNutritionEvaluation(report: null, limitResults: []);
  }

  final enabled = restrictions.where((r) => r.isEnabled).toList();
  if (enabled.isEmpty) {
    return DayNutritionEvaluation(report: report, limitResults: []);
  }

  final results = <NutrientLimitResult>[];

  for (final r in enabled) {
    final actual = _nutrientValue(report, r.nutrientKey);
    if (actual < 0) continue; // 지원하지 않는 영양소 키

    results.add(NutrientLimitResult(
      nutrientKey: r.nutrientKey,
      label:
          NutritionConstants.nutrientNames[r.nutrientKey] ?? r.nutrientKey,
      actual: actual,
      limit: r.maxDailyValue,
      unit: r.unit,
      isOver: actual > r.maxDailyValue,
      reason: r.reason,
    ));
  }

  // 초과된 항목 먼저, 같은 그룹 내에서는 초과 비율 높은 순
  results.sort((a, b) {
    if (a.isOver && !b.isOver) return -1;
    if (!a.isOver && b.isOver) return 1;
    return b.ratio.compareTo(a.ratio);
  });

  return DayNutritionEvaluation(report: report, limitResults: results);
}

/// [NutritionReport]에서 [key]에 해당하는 영양소 값을 반환한다.
/// 지원하지 않는 키이면 -1을 반환한다.
double _nutrientValue(NutritionReport report, String key) {
  switch (key) {
    case 'calories':
      return report.calories;
    case 'carbohydrates':
      return report.carbohydrates;
    case 'protein':
      return report.protein;
    case 'fat':
      return report.fat;
    case 'fiber':
      return report.fiber;
    case 'sugar':
      return report.sugar;
    case 'saturatedFat':
      return report.saturatedFat;
    case 'sodium':
      return report.sodium;
    case 'potassium':
      return report.potassium;
    case 'calcium':
      return report.calcium;
    case 'iron':
      return report.iron;
    case 'vitaminC':
      return report.vitaminC;
    default:
      return -1;
  }
}
