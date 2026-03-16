import 'dart:math';

import 'package:flutter/foundation.dart';
import 'package:uuid/uuid.dart';

import '../../../fridge/domain/entities/fridge_item.dart';
import '../../../fridge/domain/entities/fridge_leftover.dart';
import '../../../health_profile/domain/entities/health_profile.dart';
import '../../../recipe/domain/entities/recipe.dart';
import '../../../recipe/domain/usecases/recommend_recipes.dart';
import '../entities/meal_plan.dart';

/// 식단 생성 우선순위 모드
enum PlanGenerationMode {
  /// 기본 균형 모드 (기존 동작)
  balanced,

  /// 냉장고 재료 최대 활용 (fridgeOnly = true)
  fridgeMaximize,

  /// 유통기한 임박 재료 우선 사용
  expiringFirst,

  /// 가격 절약 (비용 낮은 레시피 우선)
  budgetFirst,

  /// 영양소 올 그린 (Tier 1 이상만 선택)
  nutritionGreen,
}

class GenerateMealPlanParams {
  final String planId;
  final String planName;
  final DateTime startDate;
  final DateTime endDate;
  final List<String> mealTypes;
  final List<Recipe> allRecipes;
  final List<FridgeItem> fridgeItems;
  final HealthProfile? healthProfile;
  final List<HealthRestriction> healthRestrictions;
  final bool fridgeOnly;
  final int sideCount;
  final PlanGenerationMode mode;
  final Set<String> expiringIngredientIds;
  final Map<String, double> recipeCostsMap;
  final List<String> requiredTags;

  /// 냉장고 남은음식·반찬 목록. 반찬 슬롯 우선 배치에 사용됨.
  final List<FridgeLeftover> fridgeLeftovers;

  /// 질병별 영양소 일일 절대 상한선 맵.
  /// { 질병키 → { 영양소키 → 일일 최대값 } }
  /// DB의 disease_nutrient_limits 테이블에서 로드합니다.
  final Map<String, Map<String, double>> diseaseNutrientLimits;

  /// 사용자 일일 칼로리 목표 (kcal). null이면 HealthProfile 기반 자동 계산.
  final double? dailyCalorieGoal;

  GenerateMealPlanParams({
    required this.planId,
    required this.planName,
    required this.startDate,
    required this.endDate,
    required this.mealTypes,
    required this.allRecipes,
    required this.fridgeItems,
    this.healthProfile,
    this.healthRestrictions = const [],
    this.fridgeOnly = false,
    this.sideCount = 2,
    this.mode = PlanGenerationMode.nutritionGreen,
    this.expiringIngredientIds = const {},
    this.recipeCostsMap = const {},
    this.requiredTags = const [],
    this.fridgeLeftovers = const [],
    this.diseaseNutrientLimits = const {},
    this.dailyCalorieGoal,
  });
}

class GenerateMealPlan {
  // 식단 플랜 자동 생성 알고리즘 (다양성 강화 버전)
  //
  // 1. 기간 내 날짜 순회 (startDate ~ endDate)
  // 2. 각 끼니별 독립적인 최근 사용 추적 (끼니당 최대 14개)
  // 3. 하드 제외: 같은 끼니에서 최근 7회 사용 레시피 완전 제거
  // 4. 당일 교차 끼니 중복 방지 (같은 날 다른 끼니 사용 레시피 감점)
  // 5. 최고 영양 tier 후보군 + 랜덤 노이즈로 결정론적 반복 방지
  // 6. 후보 부족 시 순차적 제외 완화 (7→3→0)
  // 7. sideCount만큼 반찬(dishRole='side') 추가 (끼니당)

  // 끼니별 하드 제외 윈도우 (일)
  static const _hardExcludeWindow = 7;
  // 후보 부족 시 완화 윈도우
  static const _softExcludeWindow = 3;
  // 최상위 tier + 몇 tier까지 후보로 허용할지
  static const _tierTolerance = 1;
  // 랜덤 노이즈 범위 (±값), matchingScore에 적용
  static const _noiseMagnitude = 0.18;
  // 추천 후보 풀 크기
  static const _candidatePoolSize = 50;
  // 인분 조정 시 최소 인분 (이 이하로는 내리지 않음)
  static const _minServings = 0.25;

  // 반찬(side) 카테고리
  static const _sideCategories = {'반찬', '무침/나물', '전/부침', '샐러드'};
  // 간식(dessert) 카테고리
  static const _dessertCategories = {'빵', '음료', '떡/과자'};

  // 활동량별 에너지 소비 계수 (Harris-Benedict)
  static const _activityMultipliers = <String, double>{
    'sedentary': 1.2,
    'light': 1.375,
    'moderate': 1.55,
    'active': 1.725,
    'very_active': 1.9,
  };

  // 끼니별 일일 칼로리 배분 비율
  // 미등록 끼니(custom)는 fallback 1/n으로 계산
  static const _mealCalorieRatios = <String, double>{
    'breakfast': 0.25,
    'lunch':     0.35,
    'dinner':    0.35,
    'snack':     0.05,
  };

  // 주요리 단일 끼니에서 배정할 수 있는 최대 인분 절대 상한
  static const _maxMainServingsAbsolute = 4.0;

  // 질병별 영양소 일일 상한선은 더 이상 하드코딩하지 않습니다.
  // GenerateMealPlanParams.diseaseNutrientLimits 를 통해
  // DB(disease_nutrient_limits 테이블)에서 로드한 값을 사용합니다.

  MealPlan execute(GenerateMealPlanParams params) {
    debugPrint('[ReFeco][UseCase] GenerateMealPlan: planId=${params.planId} "${params.planName}" '
        '${params.startDate.toIso8601String().substring(0, 10)}~${params.endDate.toIso8601String().substring(0, 10)} '
        'mealTypes=${params.mealTypes} sideCount=${params.sideCount} '
        'mode=${params.mode.name} requiredTags=${params.requiredTags}');

    const uuid = Uuid();
    final rng = Random();
    final entries = <MealPlanEntry>[];

    // ── 일일 칼로리 목표 및 기본 영양 한도 계산 ────────────────────────────
    final dailyGoal = params.dailyCalorieGoal ??
        _estimateDailyCalorieGoal(params.healthProfile);
    final defaultDailyLimits = _buildDefaultDailyLimits(dailyGoal);

    debugPrint('[ReFeco][UseCase] GenerateMealPlan: 일일 칼로리 목표=${dailyGoal.toStringAsFixed(0)}kcal '
        '(나트륨≤${defaultDailyLimits['sodium']!.toStringAsFixed(0)}mg '
        '당≤${defaultDailyLimits['sugar']!.toStringAsFixed(0)}g '
        '포화지방≤${defaultDailyLimits['saturatedFat']!.toStringAsFixed(1)}g)');

    // fridgeMaximize 모드는 fridgeOnly 로 처리
    final effectiveFridgeOnly = params.fridgeOnly ||
        params.mode == PlanGenerationMode.fridgeMaximize;

    // requiredTags 사전 필터
    final baseRecipes = params.requiredTags.isEmpty
        ? params.allRecipes
        : params.allRecipes
            .where((r) =>
                params.requiredTags.every((t) => r.tags.contains(t)))
            .toList();

    // 끼니별 독립 추적: 각 끼니 타입에서 사용된 레시피 ID (최신순)
    final Map<String, List<String>> recentByMealType = {};
    // 반찬 끼니별 최근 사용 추적
    final Map<String, List<String>> sideRecentByMealType = {};
    // 당일 사용 레시피 추적 (교차 끼니 중복 방지)
    final List<String> todayUsed = [];

    final recommender = RecommendRecipes();

    // 날짜별 영양소 누적 추적 — 건강 조건 일일 예산 관리용
    // 구조: { 'yyyy-MM-dd' → { 'sodium' → 합산값, ... } }
    final Map<String, Map<String, double>> dailyNutrition = {};

    // 반찬 후보 목록 (side 카테고리만, 전체 — requiredTags 필터 적용)
    final sideRecipes = baseRecipes
        .where((r) => _sideCategories.contains(r.category))
        .toList();

    // 남은음식 배치 횟수 추적 (전체 식단 기간 동안)
    final leftoverUsageCount = <String, int>{};

    DateTime current = params.startDate;
    while (!current.isAfter(params.endDate)) {
      todayUsed.clear();
      // 하루 전체에서 공유되는 반찬 ID 목록 (아침-점심-저녁 모두 포함)
      final todaySideIds = <String>[];
      final dateKey = current.toIso8601String().substring(0, 10);

      for (final mealType in params.mealTypes) {
        // 주요리 후보: side/dessert 카테고리 제외
        var allScored = recommender.execute(
          allRecipes: baseRecipes
              .where((r) =>
                  !_sideCategories.contains(r.category) &&
                  !_dessertCategories.contains(r.category))
              .toList(),
          fridgeItems: params.fridgeItems,
          healthProfile: params.healthProfile,
          healthRestrictions: params.healthRestrictions,
          mealType: mealType,
          limit: _candidatePoolSize,
          fridgeOnly: effectiveFridgeOnly,
        );

        // expiringFirst 모드: 임박 재료 사용 레시피 matchingScore +0.3
        if (params.mode == PlanGenerationMode.expiringFirst &&
            params.expiringIngredientIds.isNotEmpty) {
          allScored = allScored.map((s) {
            final usesExpiring = s.recipe.ingredients.any((i) =>
                params.expiringIngredientIds.contains(i.ingredientId));
            if (usesExpiring) {
              return RecipeScore(
                recipe: s.recipe,
                nutritionTier: s.nutritionTier,
                healthScore: s.healthScore,
                matchingScore:
                    (s.matchingScore + 0.3).clamp(0.0, 1.0),
              );
            }
            return s;
          }).toList();
        }

        // ── 주요리: 남은음식 먼저 시도 (유통기한 임박순) ─────────────────────
        bool usedLeftoverAsMain = false;
        if (params.fridgeLeftovers.isNotEmpty) {
          final mainCandidates = [...params.fridgeLeftovers]
            ..sort((a, b) {
              if (a.expirationDate == null && b.expirationDate == null) {
                return 0;
              }
              if (a.expirationDate == null) return 1;
              if (b.expirationDate == null) return -1;
              return a.expirationDate!.compareTo(b.expirationDate!);
            });

          for (final lo in mainCandidates) {
            if (todaySideIds.contains(lo.id)) continue; // 당일 이미 사용됨
            final maxUses = _leftoverMaxUses(lo);
            if ((leftoverUsageCount[lo.id] ?? 0) >= maxUses) continue;

            final loCalories = lo.manualCalories ??
                (lo.linkedRecipeId != null
                    ? params.allRecipes
                        .where((r) => r.id == lo.linkedRecipeId)
                        .firstOrNull
                        ?.nutritionInfo
                        ?.calories
                    : null);

            entries.add(MealPlanEntry(
              id: uuid.v4(),
              mealPlanId: params.planId,
              recipeId: lo.id, // sentinel (repository가 linkedRecipeId로 해석)
              leftoverItemId: lo.id,
              date: current,
              mealType: mealType,
              servings: 1.0,
              recipeName: lo.name,
              recipeCalories: loCalories,
              dishRole: 'main',
            ));

            leftoverUsageCount[lo.id] = (leftoverUsageCount[lo.id] ?? 0) + 1;
            todaySideIds.add(lo.id); // 당일 반찬 재사용 방지
            usedLeftoverAsMain = true;

            debugPrint('[ReFeco][UseCase] GenerateMealPlan: '
                '${current.toIso8601String().substring(0, 10)} '
                '$mealType(leftover-main) → "${lo.name}" '
                '(use=${leftoverUsageCount[lo.id]}/$maxUses)');
            break;
          }
        }

        if (!usedLeftoverAsMain && allScored.isNotEmpty) {
          final typeRecent = recentByMealType.putIfAbsent(mealType, () => []);

          // ── 단계 1: 하드 제외 (같은 끼니 + 당일 중복 완전 제거) ───────────
          var candidates = allScored
              .where((s) => !todayUsed.contains(s.recipe.id))
              .toList();
          candidates = _applyHardExclusionWithServings(candidates, typeRecent);

          // 후보가 너무 적으면 윈도우 완화
          if (candidates.length < 3) {
            candidates = allScored
                .where((s) => !todayUsed.contains(s.recipe.id))
                .toList();
            candidates = _applyHardExclusion(candidates, typeRecent, _softExcludeWindow);
          }
          if (candidates.isEmpty) {
            candidates = List.of(allScored); // 최후 fallback
          }

          // ── 단계 1.5: 일일 영양 예산 필터 (기본 한도 + 건강 조건 상한선) ──
          // 오늘 지금까지 섭취한 영양소 + 이 레시피를 더했을 때
          // 기본 한도 또는 질병별 일일 한도를 초과하면 제외합니다.
          {
            final budgeted = candidates
                .where((s) => _isWithinDailyBudget(
                      s.recipe,
                      dateKey,
                      dailyNutrition,
                      params.healthProfile,
                      params.healthRestrictions,
                      params.diseaseNutrientLimits,
                      defaultDailyLimits,
                    ))
                .toList();
            if (budgeted.isNotEmpty) {
              candidates = budgeted;
            } else {
              debugPrint('[ReFeco][UseCase] GenerateMealPlan: '
                  '⚠ $dateKey $mealType — 영양 한도 내 후보 없음. '
                  '한도 완화 적용 (레시피 부족).');
            }
          }

          // ── 단계 2: nutritionGreen 모드: tier ≤ 1 필터 ─────────────────
          if (params.mode == PlanGenerationMode.nutritionGreen) {
            var greenCandidates =
                candidates.where((s) => s.nutritionTier <= 1).toList();
            if (greenCandidates.isEmpty) {
              greenCandidates =
                  candidates.where((s) => s.nutritionTier <= 2).toList();
            }
            if (greenCandidates.isNotEmpty) candidates = greenCandidates;
          }

          // ── 단계 3: 최우선 tier 결정 후 허용 범위 내 후보 수집 ─────────────
          final bestTier = candidates.map((s) => s.nutritionTier).reduce(min);
          final topCandidates = candidates
              .where((s) => s.nutritionTier <= bestTier + _tierTolerance)
              .toList();

          // ── 단계 4: 랜덤 노이즈 적용 후 정렬 ─────────────────────────────
          var withNoise = topCandidates.map((s) {
            final noise = (rng.nextDouble() * 2 - 1) * _noiseMagnitude;
            return RecipeScore(
              recipe: s.recipe,
              nutritionTier: s.nutritionTier,
              healthScore: s.healthScore,
              matchingScore: (s.matchingScore + noise).clamp(0.0, 1.0),
            );
          }).toList();

          if (params.mode == PlanGenerationMode.budgetFirst &&
              params.recipeCostsMap.isNotEmpty) {
            withNoise.sort((a, b) {
              final costA = params.recipeCostsMap[a.recipe.id] ??
                  double.infinity;
              final costB = params.recipeCostsMap[b.recipe.id] ??
                  double.infinity;
              // 100원 이상 차이 시 가격 우선 정렬
              if ((costA - costB).abs() > 100) {
                return costA.compareTo(costB);
              }
              if (a.nutritionTier != b.nutritionTier) {
                return a.nutritionTier.compareTo(b.nutritionTier);
              }
              if ((b.healthScore - a.healthScore).abs() > 0.001) {
                return b.healthScore.compareTo(a.healthScore);
              }
              return b.matchingScore.compareTo(a.matchingScore);
            });
          } else {
            withNoise.sort((a, b) {
              if (a.nutritionTier != b.nutritionTier) {
                return a.nutritionTier.compareTo(b.nutritionTier);
              }
              if ((b.healthScore - a.healthScore).abs() > 0.001) {
                return b.healthScore.compareTo(a.healthScore);
              }
              return b.matchingScore.compareTo(a.matchingScore);
            });
          }

          final best = withNoise.first;

          // ── 주요리 최대 인분: 끼니 칼로리 예산 ÷ 레시피 1인분 칼로리 ────
          // mealType에 등록된 비율이 없으면 끼니 수로 균등 분배.
          final mealRatio = _mealCalorieRatios[mealType] ??
              (1.0 / params.mealTypes.length);
          final mealCalorieBudget = dailyGoal * mealRatio;
          final recipeCalPer = best.recipe.nutritionInfo?.calories ?? 0;
          final maxMainServings = recipeCalPer > 0
              ? (mealCalorieBudget / recipeCalPer)
                    .clamp(_minServings, _maxMainServingsAbsolute)
              : 1.0;

          // ── 인분 조정: 일일 영양 예산 초과 없이 최대한 근사 ────────────
          final mainServings = _clampServings(
            best.recipe,
            dateKey,
            dailyNutrition,
            params.healthProfile,
            params.healthRestrictions,
            params.diseaseNutrientLimits,
            defaultDailyLimits,
            maxServings: maxMainServings,
          );

          entries.add(MealPlanEntry(
            id: uuid.v4(),
            mealPlanId: params.planId,
            recipeId: best.recipe.id,
            date: current,
            mealType: mealType,
            servings: mainServings,
            recipeName: best.recipe.name,
            recipeCalories: best.recipe.nutritionInfo?.calories,
            dishRole: 'main',
          ));

          // ── 추적 업데이트 ────────────────────────────────────────────────
          typeRecent.insert(0, best.recipe.id);
          if (typeRecent.length > 14) typeRecent.removeLast();
          todayUsed.add(best.recipe.id);
          _addNutritionToDaily(best.recipe, dateKey, dailyNutrition, servings: mainServings);

          debugPrint('[ReFeco][UseCase] GenerateMealPlan: '
              '${current.toIso8601String().substring(0, 10)} $mealType(main) → '
              '"${best.recipe.name}" (tier=${best.nutritionTier} '
              'servings=${mainServings.toStringAsFixed(2)} max=${maxMainServings.toStringAsFixed(2)})');
        }

        // ── 반찬 선택 (sideCount만큼): 남은음식 우선, 이후 레시피 ───────────
        if (params.sideCount > 0) {
          final sideRecent = sideRecentByMealType.putIfAbsent(mealType, () => []);
          int remainingSlots = params.sideCount;

          // 반찬 전체 합이 1인분이 되도록 개수별 분배
          final sideServings = 1.0 / params.sideCount;

          // 1) 남은음식·반찬으로 슬롯 먼저 채우기 (유통기한 임박순)
          if (params.fridgeLeftovers.isNotEmpty) {
            final sortedLeftovers = [...params.fridgeLeftovers]
              ..sort((a, b) {
                if (a.expirationDate == null && b.expirationDate == null) return 0;
                if (a.expirationDate == null) return 1;
                if (b.expirationDate == null) return -1;
                return a.expirationDate!.compareTo(b.expirationDate!);
              });

            // 당일 주요리 이름 목록 (이름 기반 중복 방지)
            final todayMainNames = entries
                .where((e) =>
                    e.date.year == current.year &&
                    e.date.month == current.month &&
                    e.date.day == current.day &&
                    e.dishRole == 'main')
                .map((e) => e.recipeName ?? '')
                .where((n) => n.isNotEmpty)
                .toSet();

            for (final lo in sortedLeftovers) {
              if (remainingSlots <= 0) break;
              // 당일 이미 배치된 반찬 중복 방지 (하루 전체 공유)
              if (todaySideIds.contains(lo.id)) continue;
              // 수량 기반 최대 배치 횟수 초과 시 스킵
              final maxUses = _leftoverMaxUses(lo);
              if ((leftoverUsageCount[lo.id] ?? 0) >= maxUses) continue;
              // 당일 주요리와 이름 중복 시 스킵
              if (todayMainNames.contains(lo.name)) continue;

              // 칼로리: manualCalories 우선, 없으면 linkedRecipeId로 레시피 조회
              final loCalories = lo.manualCalories ??
                  (lo.linkedRecipeId != null
                      ? params.allRecipes
                          .where((r) => r.id == lo.linkedRecipeId)
                          .firstOrNull
                          ?.nutritionInfo
                          ?.calories
                      : null);

              entries.add(MealPlanEntry(
                id: uuid.v4(),
                mealPlanId: params.planId,
                recipeId: lo.id, // sentinel
                leftoverItemId: lo.id,
                date: current,
                mealType: mealType,
                servings: sideServings,
                recipeName: lo.name,
                recipeCalories: loCalories,
                dishRole: 'side',
              ));

              leftoverUsageCount[lo.id] = (leftoverUsageCount[lo.id] ?? 0) + 1;
              todaySideIds.add(lo.id);
              remainingSlots--;

              debugPrint('[ReFeco][UseCase] GenerateMealPlan: '
                  '${current.toIso8601String().substring(0, 10)} $mealType(leftover) → '
                  '"${lo.name}" (use=${leftoverUsageCount[lo.id]}/$maxUses)');
            }
          }

          // 2) 나머지 슬롯은 레시피 반찬으로 채우기
          //    반찬 카테고리 레시피 우선 → 없으면 비간식 레시피 전체로 폴백
          if (remainingSlots > 0) {
            final effectiveSidePool = sideRecipes.isNotEmpty
                ? sideRecipes
                : baseRecipes
                    .where((r) => !_dessertCategories.contains(r.category))
                    .toList();

            for (var i = 0; i < remainingSlots; i++) {
              // 하드 제외: 각 반찬 레시피의 servings 기반 개별 윈도우 + 당일 중복 방지
              var sideCandidates = effectiveSidePool
                  .where((r) {
                    final window = _effectiveExcludeWindow(r.servings);
                    return !sideRecent.take(window).contains(r.id) &&
                        !todaySideIds.contains(r.id) &&
                        !todayUsed.contains(r.id);
                  })
                  .toList();

              // 하드 제외 완화: 최근 반찬만 허용, 당일 중복 방지는 유지
              if (sideCandidates.isEmpty) {
                sideCandidates = effectiveSidePool
                    .where((r) =>
                        !todaySideIds.contains(r.id) &&
                        !todayUsed.contains(r.id))
                    .toList();
              }
              if (sideCandidates.isEmpty) break;

              // 일일 영양 예산 필터 (기본 한도 + 건강 조건 상한선) — 반찬에도 동일 적용
              {
                final budgetedSides = sideCandidates
                    .where((r) => _isWithinDailyBudget(
                          r,
                          dateKey,
                          dailyNutrition,
                          params.healthProfile,
                          params.healthRestrictions,
                          params.diseaseNutrientLimits,
                          defaultDailyLimits,
                        ))
                    .toList();
                if (budgetedSides.isNotEmpty) {
                  sideCandidates = budgetedSides;
                } else {
                  debugPrint('[ReFeco][UseCase] GenerateMealPlan: '
                      '⚠ $dateKey $mealType(side) — 영양 한도 내 반찬 후보 없음.');
                }
              }

              // RecommendRecipes로 반찬 점수 계산 (영양·냉장고 재료 매칭 반영)
              final scoredSides = recommender.execute(
                allRecipes: sideCandidates,
                fridgeItems: params.fridgeItems,
                healthProfile: params.healthProfile,
                healthRestrictions: params.healthRestrictions,
                mealType: mealType,
                limit: 20,
                fridgeOnly: false, // 반찬은 fridge-only 모드에서도 제한 없이 선택
              );

              Recipe chosenSide;
              if (scoredSides.isNotEmpty) {
                final withSideNoise = scoredSides.map((s) {
                  final n = (rng.nextDouble() * 2 - 1) * _noiseMagnitude;
                  return RecipeScore(
                    recipe: s.recipe,
                    nutritionTier: s.nutritionTier,
                    healthScore: s.healthScore,
                    matchingScore: (s.matchingScore + n).clamp(0.0, 1.0),
                  );
                }).toList()
                  ..sort((a, b) {
                    if (a.nutritionTier != b.nutritionTier) {
                      return a.nutritionTier.compareTo(b.nutritionTier);
                    }
                    if ((b.healthScore - a.healthScore).abs() > 0.001) {
                      return b.healthScore.compareTo(a.healthScore);
                    }
                    return b.matchingScore.compareTo(a.matchingScore);
                  });
                chosenSide = withSideNoise.first.recipe;
              } else {
                sideCandidates.shuffle(rng);
                chosenSide = sideCandidates.first;
              }

              // ── 반찬 인분 조정: 상한선 초과 없이 최대한 근사 ────────────
              final baseSideServings = sideServings / chosenSide.servings;
              final clampedSideServings = _clampServings(
                chosenSide,
                dateKey,
                dailyNutrition,
                params.healthProfile,
                params.healthRestrictions,
                params.diseaseNutrientLimits,
                defaultDailyLimits,
                maxServings: baseSideServings,
              );

              entries.add(MealPlanEntry(
                id: uuid.v4(),
                mealPlanId: params.planId,
                recipeId: chosenSide.id,
                date: current,
                mealType: mealType,
                servings: clampedSideServings,
                recipeName: chosenSide.name,
                recipeCalories: chosenSide.nutritionInfo?.calories,
                dishRole: 'side',
              ));

              sideRecent.insert(0, chosenSide.id);
              if (sideRecent.length > 14) sideRecent.removeLast();
              todaySideIds.add(chosenSide.id);
              _addNutritionToDaily(chosenSide, dateKey, dailyNutrition, servings: clampedSideServings);

              debugPrint('[ReFeco][UseCase] GenerateMealPlan: '
                  '${current.toIso8601String().substring(0, 10)} $mealType(side${i + 1}) → '
                  '"${chosenSide.name}"');
            }
          }
        }
      }

      current = current.add(const Duration(days: 1));
    }

    final plan = MealPlan(
      id: params.planId,
      name: params.planName,
      startDate: params.startDate,
      endDate: params.endDate,
      isActive: true,
      createdAt: DateTime.now(),
      entries: entries,
    );

    debugPrint('[ReFeco][UseCase] ✓ GenerateMealPlan: ${entries.length}개 엔트리 생성');
    return plan;
  }

  /// 남은음식 [lo]를 식단에 배치할 수 있는 최대 횟수를 반환합니다.
  ///
  /// - 단위가 '인분'이면 수량(인분 수)만큼 배치 가능 (1~30 범위 내)
  /// - 그 외 단위('g', 'ml', '개' 등)는 1회만 배치 (한 번에 전량 사용 가정)
  int _leftoverMaxUses(FridgeLeftover lo) {
    if (lo.unit == '인분') return lo.quantity.ceil().clamp(1, 30);
    return 1;
  }

  /// recipe.servings 에 따른 실질적인 하드 제외 윈도우를 반환합니다.
  ///
  /// 인분이 많을수록 같은 레시피를 더 빨리 재사용할 수 있습니다.
  /// 예: servings=1 → 7, servings=2 → 4, servings=4 → 2, servings=7+ → 1
  int _effectiveExcludeWindow(int servings) {
    if (servings <= 1) return _hardExcludeWindow;
    return max(1, (_hardExcludeWindow / servings).ceil());
  }

  /// 각 후보 레시피의 servings 에 따라 개별적인 하드 제외 윈도우를 적용합니다.
  ///
  /// 인분이 많은 레시피일수록 typeRecent 에서 더 짧은 구간만 제외됩니다.
  List<RecipeScore> _applyHardExclusionWithServings(
    List<RecipeScore> scored,
    List<String> recentIds,
  ) {
    return scored.where((s) {
      final window = _effectiveExcludeWindow(s.recipe.servings);
      return !recentIds.take(window).contains(s.recipe.id);
    }).toList();
  }

  /// 끼니별 최근 사용 레시피 중 [windowSize]개를 하드 제외한 후보 목록 반환.
  List<RecipeScore> _applyHardExclusion(
    List<RecipeScore> scored,
    List<String> recentIds,
    int windowSize,
  ) {
    final excluded = recentIds.take(windowSize).toSet();
    return scored.where((s) => !excluded.contains(s.recipe.id)).toList();
  }

  // ---------------------------------------------------------------------------
  // 일일 영양 예산 관련 헬퍼
  // ---------------------------------------------------------------------------

  /// 남은 일일 영양 예산을 초과하지 않는 최대 인분을 계산합니다.
  ///
  /// 남은 일일 영양 예산 내에서 최대 허용 인분을 계산합니다.
  ///
  /// - **Soft limit** (기본 한도: 칼로리·나트륨·당·포화지방):
  ///   남은 예산이 양수일 때만 인분을 조정합니다.
  ///   이미 한도를 초과한 경우 건드리지 않습니다 (근사 허용).
  /// - **Hard limit** (질환별 상한선·사용자 정의 제한):
  ///   절대 초과 불가. 남은 예산이 0 이하면 [_minServings]로 강제 감소.
  /// 결과는 [_minServings] ~ [maxServings] 범위로 클램핑합니다.
  double _clampServings(
    Recipe recipe,
    String dateKey,
    Map<String, Map<String, double>> dailyNutrition,
    HealthProfile? profile,
    List<HealthRestriction> restrictions,
    Map<String, Map<String, double>> diseaseNutrientLimits,
    Map<String, double> defaultDailyLimits, {
    required double maxServings,
  }) {
    final nutrition = recipe.nutritionInfo;
    if (nutrition == null) return maxServings;

    final today = dailyNutrition[dateKey] ?? const {};
    double clampedMax = maxServings;

    // Soft: 이미 초과한 경우 건드리지 않고, 남은 예산이 있을 때만 인분 조정.
    void tryClampSoft(String key, double limit) {
      final perServing = _getNutrient(nutrition, key);
      if (perServing <= 0) return;
      final remaining = limit - (today[key] ?? 0.0);
      if (remaining <= 0) return; // 이미 초과 → 그냥 통과
      final maxRatio = remaining / perServing;
      if (maxRatio < clampedMax) clampedMax = maxRatio;
    }

    // Hard: 절대 초과 불가. remaining <= 0이면 _minServings로 강제.
    void tryClampHard(String key, double limit) {
      final perServing = _getNutrient(nutrition, key);
      if (perServing <= 0) return;
      final remaining = limit - (today[key] ?? 0.0);
      if (remaining <= 0) {
        clampedMax = _minServings;
        return;
      }
      final maxRatio = remaining / perServing;
      if (maxRatio < clampedMax) clampedMax = maxRatio;
    }

    // 1) 기본 한도 — Soft (칼로리, 나트륨, 당, 포화지방)
    for (final e in defaultDailyLimits.entries) {
      tryClampSoft(e.key, e.value);
    }

    // 2) 질환별 상한선 — Hard (절대 초과 불가)
    if (profile != null) {
      for (final condition in profile.healthConditions) {
        final limits = diseaseNutrientLimits[condition];
        if (limits == null) continue;
        for (final e in limits.entries) {
          tryClampHard(e.key, e.value);
        }
      }

      // 3) 사용자 정의 제한 — Hard (절대 초과 불가)
      for (final r in restrictions) {
        if (!r.isEnabled) continue;
        tryClampHard(r.nutrientKey, r.maxDailyValue);
      }
    }

    // 0.25 단위로 내림 스냅 (예산 초과 방지)
    const step = 0.25;
    final snapped = (clampedMax / step).floor() * step;
    return snapped.clamp(_minServings, maxServings);
  }

  /// 레시피를 최소 인분([_minServings])으로 섭취했을 때
  /// **Hard limit**(질환별·사용자 정의 제한)을 초과하는지 확인합니다.
  ///
  /// Hard limit에서 최소 인분도 초과하면 false로 후보 제외합니다.
  /// Soft limit(기본 한도)은 초과해도 후보에서 제외하지 않습니다.
  /// 실제 인분은 [_clampServings]에서 별도 조정됩니다.
  bool _isWithinDailyBudget(
    Recipe recipe,
    String dateKey,
    Map<String, Map<String, double>> dailyNutrition,
    HealthProfile? profile,
    List<HealthRestriction> restrictions,
    Map<String, Map<String, double>> diseaseNutrientLimits,
    Map<String, double> defaultDailyLimits, // soft limit용, 여기서는 미사용
  ) {
    final nutrition = recipe.nutritionInfo;
    if (nutrition == null) return true;

    // Soft limit(기본 한도)은 체크하지 않음 — 초과해도 후보 제외 안 함
    if (profile == null) return true;

    final today = dailyNutrition[dateKey] ?? const {};

    bool exceedsHardLimit(String key, double limit) {
      final current = today[key] ?? 0.0;
      final added = _getNutrient(nutrition, key) * _minServings;
      return current + added > limit;
    }

    // Hard limit만 체크: 질환별 + 사용자 정의
    for (final condition in profile.healthConditions) {
      final limits = diseaseNutrientLimits[condition];
      if (limits == null) continue;
      for (final entry in limits.entries) {
        if (exceedsHardLimit(entry.key, entry.value)) return false;
      }
    }

    for (final r in restrictions) {
      if (!r.isEnabled) continue;
      if (exceedsHardLimit(r.nutrientKey, r.maxDailyValue)) return false;
    }

    return true;
  }

  /// 선택된 레시피의 영양소를 [dateKey] 날짜의 일일 누적치에 더합니다.
  /// [servings]를 곱해 실제 섭취량을 반영합니다.
  void _addNutritionToDaily(
    Recipe recipe,
    String dateKey,
    Map<String, Map<String, double>> dailyNutrition, {
    double servings = 1.0,
  }) {
    final nutrition = recipe.nutritionInfo;
    if (nutrition == null) return;

    final today = dailyNutrition.putIfAbsent(dateKey, () => {});
    void add(String key, double value) =>
        today[key] = (today[key] ?? 0.0) + value * servings;

    add('sodium',        nutrition.sodium);
    add('sugar',         nutrition.sugar);
    add('saturatedFat',  nutrition.saturatedFat);
    add('cholesterol',   nutrition.cholesterol);
    add('protein',       nutrition.protein);
    add('potassium',     nutrition.potassium);
    add('carbohydrates', nutrition.carbohydrates);
    add('fat',           nutrition.fat);
    add('calories',      nutrition.calories);
    add('fiber',         nutrition.fiber);
    add('iron',          nutrition.iron);
  }

  // ---------------------------------------------------------------------------
  // 일일 칼로리 목표 및 기본 영양 한도
  // ---------------------------------------------------------------------------

  /// Harris-Benedict 공식으로 일일 에너지 필요량(kcal)을 추정합니다.
  ///
  /// 체중·키가 없는 경우 성별 평균값을 사용합니다.
  /// 결과는 최소 1200kcal ~ 최대 4000kcal로 클램핑합니다.
  double _estimateDailyCalorieGoal(HealthProfile? profile) {
    if (profile == null) return 2000.0;

    final isFemale = profile.gender == 'female';
    final weight = profile.weightKg ?? (isFemale ? 58.0 : 70.0);
    final height = profile.heightCm ?? (isFemale ? 160.0 : 170.0);
    final age = profile.age;

    final double bmr;
    if (isFemale) {
      bmr = 447.593 + (9.247 * weight) + (3.098 * height) - (4.330 * age);
    } else {
      bmr = 88.362 + (13.397 * weight) + (4.799 * height) - (5.677 * age);
    }

    final multiplier =
        _activityMultipliers[profile.activityLevel] ?? 1.55;
    return (bmr * multiplier).clamp(1200.0, 4000.0);
  }

  /// 일일 칼로리 목표를 기준으로 기본 영양 한도 맵을 생성합니다.
  ///
  /// - 칼로리: [dailyGoal] kcal
  /// - 나트륨: 2300 mg (한국 영양소 섭취기준 성인 목표량)
  /// - 당:     총 에너지의 10% ÷ 4 kcal/g
  /// - 포화지방: 총 에너지의 7% ÷ 9 kcal/g
  Map<String, double> _buildDefaultDailyLimits(double dailyGoal) => {
        'calories':     dailyGoal,
        'sodium':       2300.0,
        'sugar':        dailyGoal * 0.10 / 4.0,
        'saturatedFat': dailyGoal * 0.07 / 9.0,
      };

  /// NutritionInfo 객체에서 키(문자열)로 영양소 값을 꺼냅니다.
  double _getNutrient(dynamic nutrition, String key) => switch (key) {
        'sodium'        => nutrition.sodium        as double,
        'sugar'         => nutrition.sugar         as double,
        'saturatedFat'  => nutrition.saturatedFat  as double,
        'cholesterol'   => nutrition.cholesterol   as double,
        'protein'       => nutrition.protein       as double,
        'potassium'     => nutrition.potassium     as double,
        'carbohydrates' => nutrition.carbohydrates as double,
        'fat'           => nutrition.fat           as double,
        'calories'      => nutrition.calories      as double,
        'fiber'         => nutrition.fiber         as double,
        'iron'          => nutrition.iron          as double,
        _               => 0.0,
      };
}
