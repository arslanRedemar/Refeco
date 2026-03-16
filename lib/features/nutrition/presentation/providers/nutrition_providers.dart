import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../../core/constants/nutrition_constants.dart';
import '../../../../core/providers/core_providers.dart';
import '../../../fridge/presentation/providers/fridge_providers.dart';
import '../../../health_profile/domain/entities/health_profile.dart';
import '../../../health_profile/presentation/providers/health_profile_providers.dart';
import '../../../meal_plan/presentation/providers/meal_plan_providers.dart';
import '../../../nutrition/domain/entities/nutrient_alert.dart';
import '../../../nutrition/domain/entities/nutrient_status.dart';
import '../../../nutrition/domain/entities/nutrition_report.dart';
import '../../../nutrition/domain/entities/user_nutrition_goal.dart';
import '../../../recipe/presentation/providers/recipe_providers.dart';

part 'nutrition_providers.g.dart';

// ---------------------------------------------------------------------------
// NutritionGoals — value object holding all 20 nutrient targets
// ---------------------------------------------------------------------------

/// Holds the daily recommended nutrition goals as a map of nutrient key to goal value.
///
/// Values come from one of three sources (highest priority first):
/// 1. [effectiveGoalsProvider] — user-overridden values from the DB
/// 2. [nutritionGoalsProvider] — profile-based TDEE calculation
/// 3. [NutritionConstants] — hard-coded Korean dietary reference intakes
class NutritionGoals {
  final double calories;
  final double carbohydrates;
  final double protein;
  final double fat;
  final double fiber;
  final double sugar;
  final double saturatedFat;
  final double sodium;
  final double potassium;
  final double calcium;
  final double iron;
  final double vitaminC;
  final double cholesterol;
  final double transFat;
  final double zinc;
  final double phosphorus;
  final double vitaminA;
  final double vitaminD;
  final double folate;
  final double vitaminB12;

  const NutritionGoals({
    required this.calories,
    required this.carbohydrates,
    required this.protein,
    required this.fat,
    required this.fiber,
    required this.sugar,
    required this.saturatedFat,
    required this.sodium,
    required this.potassium,
    required this.calcium,
    required this.iron,
    required this.vitaminC,
    required this.cholesterol,
    required this.transFat,
    required this.zinc,
    required this.phosphorus,
    required this.vitaminA,
    required this.vitaminD,
    required this.folate,
    required this.vitaminB12,
  });

  /// Returns a default [NutritionGoals] based on [NutritionConstants].
  factory NutritionGoals.defaults() {
    return const NutritionGoals(
      calories: NutritionConstants.dailyCalories,
      carbohydrates: NutritionConstants.dailyCarbohydrates,
      protein: NutritionConstants.dailyProtein,
      fat: NutritionConstants.dailyFat,
      fiber: NutritionConstants.dailyFiber,
      sugar: NutritionConstants.dailySugar,
      saturatedFat: NutritionConstants.dailySaturatedFat,
      sodium: NutritionConstants.dailySodium,
      potassium: NutritionConstants.dailyPotassium,
      calcium: NutritionConstants.dailyCalcium,
      iron: NutritionConstants.dailyIron,
      vitaminC: NutritionConstants.dailyVitaminC,
      cholesterol: NutritionConstants.dailyCholesterol,
      transFat: NutritionConstants.dailyTransFat,
      zinc: NutritionConstants.dailyZinc,
      phosphorus: NutritionConstants.dailyPhosphorus,
      vitaminA: NutritionConstants.dailyVitaminA,
      vitaminD: NutritionConstants.dailyVitaminD,
      folate: NutritionConstants.dailyFolate,
      vitaminB12: NutritionConstants.dailyVitaminB12,
    );
  }

  /// Returns the goal value for a given nutrient key.
  double goalFor(String key) {
    switch (key) {
      case 'calories':
        return calories;
      case 'carbohydrates':
        return carbohydrates;
      case 'protein':
        return protein;
      case 'fat':
        return fat;
      case 'fiber':
        return fiber;
      case 'sugar':
        return sugar;
      case 'saturatedFat':
        return saturatedFat;
      case 'sodium':
        return sodium;
      case 'potassium':
        return potassium;
      case 'calcium':
        return calcium;
      case 'iron':
        return iron;
      case 'vitaminC':
        return vitaminC;
      case 'cholesterol':
        return cholesterol;
      case 'transFat':
        return transFat;
      case 'zinc':
        return zinc;
      case 'phosphorus':
        return phosphorus;
      case 'vitaminA':
        return vitaminA;
      case 'vitaminD':
        return vitaminD;
      case 'folate':
        return folate;
      case 'vitaminB12':
        return vitaminB12;
      default:
        return 0.0;
    }
  }

  /// Returns a copy of this [NutritionGoals] with the given field overridden.
  NutritionGoals copyWithKey(String key, double value) {
    return NutritionGoals(
      calories: key == 'calories' ? value : calories,
      carbohydrates: key == 'carbohydrates' ? value : carbohydrates,
      protein: key == 'protein' ? value : protein,
      fat: key == 'fat' ? value : fat,
      fiber: key == 'fiber' ? value : fiber,
      sugar: key == 'sugar' ? value : sugar,
      saturatedFat: key == 'saturatedFat' ? value : saturatedFat,
      sodium: key == 'sodium' ? value : sodium,
      potassium: key == 'potassium' ? value : potassium,
      calcium: key == 'calcium' ? value : calcium,
      iron: key == 'iron' ? value : iron,
      vitaminC: key == 'vitaminC' ? value : vitaminC,
      cholesterol: key == 'cholesterol' ? value : cholesterol,
      transFat: key == 'transFat' ? value : transFat,
      zinc: key == 'zinc' ? value : zinc,
      phosphorus: key == 'phosphorus' ? value : phosphorus,
      vitaminA: key == 'vitaminA' ? value : vitaminA,
      vitaminD: key == 'vitaminD' ? value : vitaminD,
      folate: key == 'folate' ? value : folate,
      vitaminB12: key == 'vitaminB12' ? value : vitaminB12,
    );
  }
}

// ---------------------------------------------------------------------------
// TDEE helpers
// ---------------------------------------------------------------------------

/// Computes TDEE (Total Daily Energy Expenditure) from a health profile using
/// the Mifflin-St Jeor equation and the Harris-Benedict activity multiplier.
double _computeTdee(HealthProfile profile) {
  final weight = profile.weightKg;
  final height = profile.heightCm;
  final age = profile.age;
  final gender = profile.gender;

  // If essential measurements are missing, fall back to default calories.
  if (weight == null || height == null) {
    return NutritionConstants.dailyCalories;
  }

  // Mifflin-St Jeor BMR formula.
  final double bmr = gender == 'female'
      ? 10 * weight + 6.25 * height - 5 * age - 161
      : 10 * weight + 6.25 * height - 5 * age + 5;

  // Activity multiplier (Harris-Benedict).
  final double multiplier;
  switch (profile.activityLevel) {
    case 'sedentary':
      multiplier = 1.2;
    case 'light':
      multiplier = 1.375;
    case 'moderate':
      multiplier = 1.55;
    case 'active':
      multiplier = 1.725;
    case 'very_active':
      multiplier = 1.9;
    default:
      multiplier = 1.55;
  }

  return bmr * multiplier;
}

/// Derives macro and micro nutrient goals from a TDEE-based calorie target,
/// applying personalised adjustments for age, gender, weight, and health conditions.
NutritionGoals _personalizedGoalsFromProfile(
    HealthProfile profile, double tdee) {
  final conditions = profile.healthConditions;
  final age = profile.age;
  final gender = profile.gender;
  final weight = profile.weightKg ?? 60.0;
  final activityLevel = profile.activityLevel;

  // --- Carbohydrates ---
  // Base: 50 % of TDEE / 4 kcal per gram.
  // Diabetes: lower to 45 %.
  final double carbRatio =
      conditions.contains('diabetes') ? 0.45 : 0.50;
  final double carbs = (tdee * carbRatio) / 4;

  // --- Protein ---
  // Base: max(50g, weight × 0.8).
  // Kidney disease: weight × 0.8, capped at 50 g (2025 KDRI).
  // High activity: weight × 1.2.
  final double protein;
  if (conditions.contains('kidney_disease')) {
    protein = (weight * 0.8).clamp(0, 50.0);
  } else if (activityLevel == 'active' || activityLevel == 'very_active') {
    protein = (weight * 1.2).clamp(50.0, double.infinity);
  } else {
    protein = (weight * 0.8).clamp(50.0, double.infinity);
  }

  // --- Fat ---
  // Base: 30 % of TDEE / 9 kcal per gram.
  // Hyperlipidemia: lower to 25 %.
  final double fatRatio =
      conditions.contains('hyperlipidemia') ? 0.25 : 0.30;
  final double fat = (tdee * fatRatio) / 9;

  // --- Fiber ---
  // Base: 28 g. Age 50+: 21 g.
  final double fiber = age >= 50 ? 21.0 : 28.0;

  // --- Sugar ---
  // Base: 50 g. Diabetes: 50 g (대한당뇨병학회 권고 상한, applyRestrictions와 일치).
  final double sugar = conditions.contains('diabetes') ? 50.0 : 50.0;

  // --- Saturated fat ---
  // Base: 20 g. Hyperlipidemia: 15 g.
  final double saturatedFat =
      conditions.contains('hyperlipidemia') ? 15.0 : 20.0;

  // --- Sodium ---
  // Base: 2,300 mg (2025 KDRI 목표섭취량).
  // 고혈압: 1,500 mg (applyRestrictions와 일치).
  // 신장질환: 2,000 mg (applyRestrictions와 일치; 고혈압 복합 시 1,500 적용).
  final double sodium;
  if (conditions.contains('hypertension')) {
    sodium = 1500.0;
  } else if (conditions.contains('kidney_disease')) {
    sodium = 2000.0;
  } else {
    sodium = 2300.0;
  }

  // --- Potassium ---
  // Base: 4 700 mg. Kidney disease: restricted to 2 000 mg.
  final double potassium =
      conditions.contains('kidney_disease') ? 2000.0 : 4700.0;

  // --- Calcium ---
  // 19–50 years: 1 000 mg. 51+: 1 200 mg.
  final double calcium = age >= 51 ? 1200.0 : 1000.0;

  // --- Iron ---
  // Male or female 51+: 8 mg. Female 19–50: 18 mg.
  // Anemia adds 4 mg on top of the base.
  final double ironBase;
  if (gender == 'female' && age >= 19 && age <= 50) {
    ironBase = 18.0;
  } else {
    ironBase = 8.0;
  }
  final double iron =
      ironBase + (conditions.contains('anemia') ? 4.0 : 0.0);

  // --- Vitamin C ---
  // No personalisation — use default.
  const double vitaminC = NutritionConstants.dailyVitaminC;

  // --- Cholesterol ---
  // Base: 300mg (2025 KDRI 상한). 고지혈증: 200mg.
  final double cholesterol =
      conditions.contains('hyperlipidemia') ? 200.0 : 300.0;

  // --- Trans fat ---
  // Base: 2g (2025 KDRI 기준). 고지혈증: 1g.
  final double transFat =
      conditions.contains('hyperlipidemia') ? 1.0 : 2.0;

  // --- Zinc ---
  // 성인 남성: 10mg (51세+: 9mg). 성인 여성: 8mg (51세+: 7mg).
  final double zinc;
  if (gender == 'female') {
    zinc = age >= 51 ? 7.0 : 8.0;
  } else {
    zinc = age >= 51 ? 9.0 : 10.0;
  }

  // --- Phosphorus ---
  // Base: 700mg (2025 KDRI 권장). 신장질환: 800mg (상한으로 처리).
  final double phosphorus =
      conditions.contains('kidney_disease') ? 800.0 : 700.0;

  // --- Vitamin A ---
  // 성인 남성: 800ug RAE. 성인 여성: 650ug RAE.
  final double vitaminA = gender == 'female' ? 650.0 : 800.0;

  // --- Vitamin D ---
  // 19세+: 10ug. 65세+: 15ug.
  final double vitaminD = age >= 65 ? 15.0 : 10.0;

  // --- Folate ---
  // Base: 400ug DFE. (임신·수유 케이스는 건강프로필에 별도 반영 없으므로 고정값 사용)
  const double folate = 400.0;

  // --- Vitamin B12 ---
  // No personalisation — use default.
  const double vitaminB12 = NutritionConstants.dailyVitaminB12;

  return NutritionGoals(
    calories: tdee,
    carbohydrates: carbs,
    protein: protein,
    fat: fat,
    fiber: fiber,
    sugar: sugar,
    saturatedFat: saturatedFat,
    sodium: sodium,
    potassium: potassium,
    calcium: calcium,
    iron: iron,
    vitaminC: vitaminC,
    cholesterol: cholesterol,
    transFat: transFat,
    zinc: zinc,
    phosphorus: phosphorus,
    vitaminA: vitaminA,
    vitaminD: vitaminD,
    folate: folate,
    vitaminB12: vitaminB12,
  );
}

// ---------------------------------------------------------------------------
// nutritionGoalsProvider — profile-based personalised goals
// ---------------------------------------------------------------------------

/// Provides personalised daily nutrition goals.
///
/// If an active health profile exists with weight + height information,
/// TDEE-based goals are calculated with per-nutrient personalisation
/// for age, gender, weight, and health conditions.
/// Otherwise, default constants are used.
@riverpod
Future<NutritionGoals> nutritionGoals(NutritionGoalsRef ref) async {
  final profileData = await ref.watch(activeHealthProfileProvider.future);

  if (profileData == null) {
    return NutritionGoals.defaults();
  }

  final profile = profileData.profile;

  // Only use TDEE calculation when weight and height are provided.
  if (profile.weightKg == null || profile.heightCm == null) {
    return NutritionGoals.defaults();
  }

  final tdee = _computeTdee(profile);
  return _personalizedGoalsFromProfile(profile, tdee);
}

// ---------------------------------------------------------------------------
// userNutritionGoalsProvider — DB-backed user overrides (reactive stream)
// ---------------------------------------------------------------------------

/// Streams the list of user-defined nutrition goal overrides from the database.
///
/// Each item represents one nutrient whose goal the user has manually set.
/// Only items with [UserNutritionGoal.isEnabled] == true are applied by
/// [effectiveGoalsProvider].
@riverpod
Stream<List<UserNutritionGoal>> userNutritionGoals(
    UserNutritionGoalsRef ref) {
  final dao = ref.watch(appDatabaseProvider).userNutritionGoalsDao;
  return dao.getAllGoals().map((rows) => rows
      .map((row) => UserNutritionGoal(
            nutrientKey: row.nutrientKey,
            customGoalValue: row.customGoalValue,
            isEnabled: row.isEnabled,
            updatedAt: row.updatedAt,
          ))
      .toList());
}

// ---------------------------------------------------------------------------
// effectiveGoalsProvider — merged goals (user overrides on top of profile goals)
// ---------------------------------------------------------------------------

/// Provides the effective daily nutrition goals that are actually used in the UI.
///
/// User-defined overrides (from [userNutritionGoalsProvider]) with
/// [UserNutritionGoal.isEnabled] == true replace the corresponding profile-based
/// values from [nutritionGoalsProvider].
@riverpod
Future<NutritionGoals> effectiveGoals(EffectiveGoalsRef ref) async {
  // Watch as AsyncValue so we can use the cached value when available.
  // This prevents going back to loading state every time userNutritionGoalsProvider
  // (Stream) emits a new event — only the very first load awaits the future.
  final baseAsync = ref.watch(nutritionGoalsProvider);
  final NutritionGoals base;
  if (baseAsync.hasValue) {
    // Already computed — use cached value immediately (no loading flash).
    base = baseAsync.requireValue;
  } else {
    // First load: wait for the profile-based goals to be ready.
    base = await ref.watch(nutritionGoalsProvider.future);
  }

  // User overrides from the database (stream; use valueOrNull for sync access).
  final userGoals =
      ref.watch(userNutritionGoalsProvider).valueOrNull ?? [];

  // Apply each enabled user override to the base goals.
  NutritionGoals effective = base;
  for (final goal in userGoals) {
    if (goal.isEnabled) {
      effective = effective.copyWithKey(goal.nutrientKey, goal.customGoalValue);
    }
  }

  return effective;
}

// ---------------------------------------------------------------------------
// nutrientStatusProvider — ratio-based status with disease-critical override
// ---------------------------------------------------------------------------

/// Returns the [NutrientStatus] for [nutrientKey] given the [actual] intake.
///
/// First checks disease-specific danger thresholds from the active health
/// profile; if a threshold is crossed the status is [NutrientStatus.diseaseCritical].
/// Otherwise the ratio of [actual] to the effective goal determines the status.
@riverpod
Future<NutrientStatus> nutrientStatus(
  NutrientStatusRef ref,
  String nutrientKey,
  double actual,
) async {
  final goals = await ref.watch(effectiveGoalsProvider.future);
  final goal = goals.goalFor(nutrientKey);

  // Retrieve active health profile for disease-threshold checks.
  final profileData = await ref.watch(activeHealthProfileProvider.future);
  final profile = profileData?.profile;

  if (profile != null) {
    final conditions = profile.healthConditions;
    final tdee = (profile.weightKg != null && profile.heightCm != null)
        ? _computeTdee(profile)
        : NutritionConstants.dailyCalories;

    // Check each disease-specific danger threshold.
    final isCritical = _checkDiseaseCritical(
      nutrientKey: nutrientKey,
      actual: actual,
      conditions: conditions,
      tdee: tdee,
    );
    if (isCritical) return NutrientStatus.diseaseCritical;
  }

  // Fall through to ratio-based classification.
  if (goal <= 0) return NutrientStatus.appropriate;

  final ratio = actual / goal;

  if (ratio < 0.5) return NutrientStatus.criticalLow;
  if (ratio < 0.8) return NutrientStatus.insufficient;
  if (ratio <= 1.2) return NutrientStatus.appropriate;
  if (ratio <= 1.5) return NutrientStatus.slightExcess;
  return NutrientStatus.excessive;
}

/// Returns true when [actual] crosses a disease-specific danger threshold
/// for [nutrientKey] given the active [conditions].
bool _checkDiseaseCritical({
  required String nutrientKey,
  required double actual,
  required List<String> conditions,
  required double tdee,
}) {
  for (final condition in conditions) {
    switch (condition) {
      // 고혈압: 제한 기준(1,500mg) 초과 시 위험 상태
      case 'hypertension':
        if (nutrientKey == 'sodium' && actual > 1500) return true;
        if (nutrientKey == 'potassium' && actual < 3000) return true;
      case 'diabetes':
        if (nutrientKey == 'sugar' && actual > 50) return true;
        if (nutrientKey == 'carbohydrates' &&
            actual > (tdee * 0.55) / 4) {
          return true;
        }
      case 'hyperlipidemia':
        if (nutrientKey == 'saturatedFat' && actual > 15) return true;
        if (nutrientKey == 'fat' && actual > (tdee * 0.35) / 9) return true;
        if (nutrientKey == 'cholesterol' && actual > 200) return true;
        if (nutrientKey == 'transFat' && actual > 2) return true;
      // 신장질환: 제한 기준(나트륨 2,000mg / 칼륨 2,000mg) 초과 시 위험
      case 'kidney_disease':
        if (nutrientKey == 'protein' && actual > 50) return true;
        if (nutrientKey == 'potassium' && actual > 2000) return true;
        if (nutrientKey == 'sodium' && actual > 2000) return true;
        if (nutrientKey == 'phosphorus' && actual > 800) return true;
      case 'anemia':
        if (nutrientKey == 'iron' && actual < 8) return true;
        if (nutrientKey == 'vitaminC' && actual < 50) return true;
    }
  }
  return false;
}

// ---------------------------------------------------------------------------
// diseaseAlertsProvider — active disease + threshold alert list
// ---------------------------------------------------------------------------

/// Returns the list of [NutrientAlert]s for today's nutrition intake.
///
/// An alert is generated for each disease-nutrient pair whose threshold
/// has been crossed based on the active health profile's conditions.
@riverpod
Future<List<NutrientAlert>> diseaseAlerts(DiseaseAlertsRef ref) async {
  final profileData = await ref.watch(activeHealthProfileProvider.future);
  if (profileData == null) return [];

  final profile = profileData.profile;
  final conditions = profile.healthConditions;
  if (conditions.isEmpty) return [];

  final today = DateTime.now();
  final normalised = DateTime(today.year, today.month, today.day);
  final report = await ref.watch(nutritionByDateProvider(normalised).future);
  if (report == null) return [];

  final tdee = (profile.weightKg != null && profile.heightCm != null)
      ? _computeTdee(profile)
      : NutritionConstants.dailyCalories;

  final alerts = <NutrientAlert>[];

  // Disease-specific alert rules (mirrors NUTRITION.md thresholds table).
  for (final condition in conditions) {
    switch (condition) {
      // 고혈압: 나트륨 1,500mg(제한 기준) 초과 시 경고/위험
      case 'hypertension':
        if (report.sodium > 1500) {
          alerts.add(const NutrientAlert(
            nutrientKey: 'sodium',
            condition: 'hypertension',
            message: '나트륨이 고혈압 제한(1,500mg)을 초과했습니다',
            severity: 'danger',
          ));
        }
        if (report.potassium < 3000) {
          alerts.add(const NutrientAlert(
            nutrientKey: 'potassium',
            condition: 'hypertension',
            message: '칼륨 섭취가 부족하면 혈압 조절이 어렵습니다',
            severity: 'warning',
          ));
        }
      // 당뇨: 당류 50g(제한 기준) 초과 시 경고
      case 'diabetes':
        if (report.sugar > 50) {
          alerts.add(const NutrientAlert(
            nutrientKey: 'sugar',
            condition: 'diabetes',
            message: '당류가 제한(50g)을 초과했습니다. 혈당 급상승 위험',
            severity: 'danger',
          ));
        }
        if (report.carbohydrates > (tdee * 0.55) / 4) {
          alerts.add(const NutrientAlert(
            nutrientKey: 'carbohydrates',
            condition: 'diabetes',
            message: '탄수화물 과다 섭취가 혈당 조절을 방해합니다',
            severity: 'warning',
          ));
        }
      // 고지혈증: 포화지방 15g(제한 기준) 초과 시 경고
      case 'hyperlipidemia':
        if (report.saturatedFat > 15) {
          alerts.add(const NutrientAlert(
            nutrientKey: 'saturatedFat',
            condition: 'hyperlipidemia',
            message: '포화지방이 제한(15g)을 초과했습니다. 고지혈증 악화 위험',
            severity: 'danger',
          ));
        }
        if (report.fat > (tdee * 0.35) / 9) {
          alerts.add(const NutrientAlert(
            nutrientKey: 'fat',
            condition: 'hyperlipidemia',
            message: '지방 섭취가 과합니다. 심혈관 건강에 주의하세요',
            severity: 'warning',
          ));
        }
        if (report.cholesterol > 200) {
          alerts.add(const NutrientAlert(
            nutrientKey: 'cholesterol',
            condition: 'hyperlipidemia',
            message: '콜레스테롤이 고지혈증 제한(200mg)을 초과했습니다',
            severity: 'danger',
          ));
        }
        if (report.transFat > 2) {
          alerts.add(const NutrientAlert(
            nutrientKey: 'transFat',
            condition: 'hyperlipidemia',
            message: '트랜스지방 섭취가 권장 상한(2g)을 초과했습니다',
            severity: 'danger',
          ));
        }
      // 신장질환: 제한 기준(나트륨 2,000mg / 칼륨 2,000mg) 초과 시 경고
      case 'kidney_disease':
        if (report.protein > 50) {
          alerts.add(const NutrientAlert(
            nutrientKey: 'protein',
            condition: 'kidney_disease',
            message: '단백질 과다 섭취는 신장에 큰 부담을 줍니다',
            severity: 'danger',
          ));
        }
        if (report.potassium > 2000) {
          alerts.add(const NutrientAlert(
            nutrientKey: 'potassium',
            condition: 'kidney_disease',
            message: '칼륨이 제한(2,000mg)을 초과했습니다. 신장질환 주의',
            severity: 'danger',
          ));
        }
        if (report.sodium > 2000) {
          alerts.add(const NutrientAlert(
            nutrientKey: 'sodium',
            condition: 'kidney_disease',
            message: '나트륨이 신장질환 제한(2,000mg)을 초과했습니다',
            severity: 'warning',
          ));
        }
        if (report.phosphorus > 800) {
          alerts.add(const NutrientAlert(
            nutrientKey: 'phosphorus',
            condition: 'kidney_disease',
            message: '인이 신장질환 제한(800mg)을 초과했습니다',
            severity: 'danger',
          ));
        }
      case 'anemia':
        if (report.iron < 8) {
          alerts.add(const NutrientAlert(
            nutrientKey: 'iron',
            condition: 'anemia',
            message: '철분이 매우 부족합니다. 빈혈이 악화될 수 있습니다',
            severity: 'danger',
          ));
        }
        if (report.vitaminC < 50) {
          alerts.add(const NutrientAlert(
            nutrientKey: 'vitaminC',
            condition: 'anemia',
            message: '비타민C 섭취를 늘리면 철분 흡수율이 높아집니다',
            severity: 'warning',
          ));
        }
    }
  }

  return alerts;
}

// ---------------------------------------------------------------------------
// NutritionGoalNotifier — write operations for user goal overrides
// ---------------------------------------------------------------------------

/// Notifier that handles creating, updating, and deleting user-defined
/// nutrition goal overrides in the database.
///
/// After each write operation the effective goals are invalidated so that
/// all listening widgets rebuild with the latest values.
@riverpod
class NutritionGoalNotifier extends _$NutritionGoalNotifier {
  @override
  void build() {}

  /// Saves or updates the custom goal for [nutrientKey] to [value].
  Future<void> setGoal(String nutrientKey, double value) async {
    final dao = ref.read(appDatabaseProvider).userNutritionGoalsDao;
    await dao.upsertGoal(nutrientKey, value);
    ref.invalidate(effectiveGoalsProvider);
    ref.invalidate(userNutritionGoalsProvider);
  }

  /// Removes the custom goal for [nutrientKey], reverting to automatic calculation.
  Future<void> resetGoal(String nutrientKey) async {
    final dao = ref.read(appDatabaseProvider).userNutritionGoalsDao;
    await dao.deleteGoal(nutrientKey);
    ref.invalidate(effectiveGoalsProvider);
    ref.invalidate(userNutritionGoalsProvider);
  }

  /// Removes all custom goals, reverting every nutrient to automatic calculation.
  Future<void> resetAllGoals() async {
    final dao = ref.read(appDatabaseProvider).userNutritionGoalsDao;
    await dao.deleteAllGoals();
    ref.invalidate(effectiveGoalsProvider);
    ref.invalidate(userNutritionGoalsProvider);
  }
}

// ---------------------------------------------------------------------------
// nutritionByDateProvider — daily nutrition report
// ---------------------------------------------------------------------------

/// Computes the [NutritionReport] for a specific date by summing nutrition data
/// from all meal plan entries that fall on that date.
@riverpod
Future<NutritionReport?> nutritionByDate(
  NutritionByDateRef ref,
  DateTime date,
) async {
  final plansAsync = ref.watch(mealPlansProvider);
  final plans = plansAsync.valueOrNull ?? [];

  double calories = 0, carbs = 0, protein = 0, fat = 0, fiber = 0;
  double sugar = 0, saturatedFat = 0, sodium = 0, potassium = 0;
  double calcium = 0, iron = 0, vitaminC = 0;
  double cholesterol = 0, transFat = 0, zinc = 0, phosphorus = 0;
  double vitaminA = 0, vitaminD = 0, folate = 0, vitaminB12 = 0;
  bool hasData = false;

  for (final plan in plans) {
    for (final entry in plan.entries) {
      final entryDate = entry.date;
      if (entryDate.year == date.year &&
          entryDate.month == date.month &&
          entryDate.day == date.day) {
        final servings = entry.servings;

        if (entry.leftoverItemId != null) {
          // ── 남은음식·반찬 entry ────────────────────────────────────────
          final lo = await ref
              .read(leftoverByIdProvider(entry.leftoverItemId!).future);
          if (lo != null) {
            if (lo.linkedRecipeId != null) {
              // 레시피 연결 시 레시피 영양 데이터 사용
              final recipe = await ref
                  .read(recipeByIdProvider(lo.linkedRecipeId!).future);
              if (recipe?.nutritionInfo != null) {
                final n = recipe!.nutritionInfo!;
                calories += n.calories * servings;
                carbs += n.carbohydrates * servings;
                protein += n.protein * servings;
                fat += n.fat * servings;
                fiber += n.fiber * servings;
                sugar += n.sugar * servings;
                saturatedFat += n.saturatedFat * servings;
                sodium += n.sodium * servings;
                potassium += n.potassium * servings;
                calcium += n.calcium * servings;
                iron += n.iron * servings;
                vitaminC += n.vitaminC * servings;
                cholesterol += n.cholesterol * servings;
                transFat += n.transFat * servings;
                zinc += n.zinc * servings;
                phosphorus += n.phosphorus * servings;
                vitaminA += n.vitaminA * servings;
                vitaminD += n.vitaminD * servings;
                folate += n.folate * servings;
                vitaminB12 += n.vitaminB12 * servings;
                hasData = true;
              }
            } else {
              // 수동 입력 4대 영양소
              final loCalories = lo.manualCalories ?? 0;
              calories += loCalories * servings;
              protein += (lo.manualProtein ?? 0) * servings;
              carbs += (lo.manualCarbohydrates ?? 0) * servings;
              fat += (lo.manualFat ?? 0) * servings;
              if (loCalories > 0) hasData = true;
            }
          }
        } else {
          // ── 일반 레시피 entry (기존 로직) ─────────────────────────────
          final recipe =
              await ref.read(recipeByIdProvider(entry.recipeId).future);
          if (recipe?.nutritionInfo != null) {
            final n = recipe!.nutritionInfo!;
            calories += n.calories * servings;
            carbs += n.carbohydrates * servings;
            protein += n.protein * servings;
            fat += n.fat * servings;
            fiber += n.fiber * servings;
            sugar += n.sugar * servings;
            saturatedFat += n.saturatedFat * servings;
            sodium += n.sodium * servings;
            potassium += n.potassium * servings;
            calcium += n.calcium * servings;
            iron += n.iron * servings;
            vitaminC += n.vitaminC * servings;
            cholesterol += n.cholesterol * servings;
            transFat += n.transFat * servings;
            zinc += n.zinc * servings;
            phosphorus += n.phosphorus * servings;
            vitaminA += n.vitaminA * servings;
            vitaminD += n.vitaminD * servings;
            folate += n.folate * servings;
            vitaminB12 += n.vitaminB12 * servings;
            hasData = true;
          }
        }
      }
    }
  }

  if (!hasData) return null;

  return NutritionReport(
    date: date,
    calories: calories,
    carbohydrates: carbs,
    protein: protein,
    fat: fat,
    fiber: fiber,
    sugar: sugar,
    saturatedFat: saturatedFat,
    sodium: sodium,
    potassium: potassium,
    calcium: calcium,
    iron: iron,
    vitaminC: vitaminC,
    cholesterol: cholesterol,
    transFat: transFat,
    zinc: zinc,
    phosphorus: phosphorus,
    vitaminA: vitaminA,
    vitaminD: vitaminD,
    folate: folate,
    vitaminB12: vitaminB12,
  );
}

// ---------------------------------------------------------------------------
// nutritionHistoryProvider — rolling N-day history
// ---------------------------------------------------------------------------

/// Computes nutrition reports for the past [days] days (including today),
/// returning them in chronological order (oldest first).
@riverpod
Future<List<NutritionReport?>> nutritionHistory(
  NutritionHistoryRef ref,
  int days,
) async {
  final today = DateTime.now();
  final results = <NutritionReport?>[];

  for (int i = days - 1; i >= 0; i--) {
    final date = DateTime(today.year, today.month, today.day - i);
    final report = await ref.read(nutritionByDateProvider(date).future);
    results.add(report);
  }

  return results;
}

// ---------------------------------------------------------------------------
// Averaging helper
// ---------------------------------------------------------------------------

/// Computes the average [NutritionReport] over a list of daily reports,
/// ignoring null (no-data) days.
NutritionReport? averageReports(List<NutritionReport?> reports, DateTime date) {
  final nonNull = reports.whereType<NutritionReport>().toList();
  if (nonNull.isEmpty) return null;

  final count = nonNull.length.toDouble();
  return NutritionReport(
    date: date,
    calories: nonNull.fold(0.0, (s, r) => s + r.calories) / count,
    carbohydrates:
        nonNull.fold(0.0, (s, r) => s + r.carbohydrates) / count,
    protein: nonNull.fold(0.0, (s, r) => s + r.protein) / count,
    fat: nonNull.fold(0.0, (s, r) => s + r.fat) / count,
    fiber: nonNull.fold(0.0, (s, r) => s + r.fiber) / count,
    sugar: nonNull.fold(0.0, (s, r) => s + r.sugar) / count,
    saturatedFat:
        nonNull.fold(0.0, (s, r) => s + r.saturatedFat) / count,
    sodium: nonNull.fold(0.0, (s, r) => s + r.sodium) / count,
    potassium: nonNull.fold(0.0, (s, r) => s + r.potassium) / count,
    calcium: nonNull.fold(0.0, (s, r) => s + r.calcium) / count,
    iron: nonNull.fold(0.0, (s, r) => s + r.iron) / count,
    vitaminC: nonNull.fold(0.0, (s, r) => s + r.vitaminC) / count,
    cholesterol:
        nonNull.fold(0.0, (s, r) => s + r.cholesterol) / count,
    transFat: nonNull.fold(0.0, (s, r) => s + r.transFat) / count,
    zinc: nonNull.fold(0.0, (s, r) => s + r.zinc) / count,
    phosphorus: nonNull.fold(0.0, (s, r) => s + r.phosphorus) / count,
    vitaminA: nonNull.fold(0.0, (s, r) => s + r.vitaminA) / count,
    vitaminD: nonNull.fold(0.0, (s, r) => s + r.vitaminD) / count,
    folate: nonNull.fold(0.0, (s, r) => s + r.folate) / count,
    vitaminB12: nonNull.fold(0.0, (s, r) => s + r.vitaminB12) / count,
  );
}

// ---------------------------------------------------------------------------
// weeklyAverageNutritionProvider / monthlyAverageNutritionProvider
// ---------------------------------------------------------------------------

/// Provides the weekly average [NutritionReport] (last 7 days).
@riverpod
Future<NutritionReport?> weeklyAverageNutrition(
  WeeklyAverageNutritionRef ref,
) async {
  final reports = await ref.watch(nutritionHistoryProvider(7).future);
  final today = DateTime.now();
  return averageReports(reports, today);
}

/// Provides the monthly average [NutritionReport] (last 30 days).
@riverpod
Future<NutritionReport?> monthlyAverageNutrition(
  MonthlyAverageNutritionRef ref,
) async {
  final reports = await ref.watch(nutritionHistoryProvider(30).future);
  final today = DateTime.now();
  return averageReports(reports, today);
}
