import 'dart:developer' as developer;

import 'package:flutter/foundation.dart';

import '../../../../core/constants/nutrition_constants.dart';
import '../../../fridge/domain/entities/fridge_item.dart';
import '../../../health_profile/domain/entities/health_profile.dart';
import '../entities/recipe.dart';

/// Result of recipe recommendation scoring using priority-tier based ranking.
///
/// [nutritionTier] is 0 (perfect) to 3 (unsuitable/no data).
/// [healthScore]  is always 1.0 when no health conditions exist or no profile.
/// [matchingScore] is 0.0–1.0 representing fridge ingredient coverage.
class RecipeScore {
  final Recipe recipe;

  /// Nutrition balance tier (0 = perfect, 1 = good, 2 = poor, 3 = unsuitable).
  /// Lower is better.
  final int nutritionTier;

  /// Health condition suitability score (0.0–1.0).
  /// Always 1.0 when no health conditions or no profile.
  final double healthScore;

  /// Fridge ingredient matching score (0.0–1.0).
  final double matchingScore;

  const RecipeScore({
    required this.recipe,
    required this.nutritionTier,
    required this.healthScore,
    required this.matchingScore,
  });
}

/// 추천 알고리즘 각 단계의 입력/출력 개수와 소요 시간을 담는 타입.
class RecommendationPhaseStats {
  const RecommendationPhaseStats({
    required this.phaseName,
    required this.inputCount,
    required this.outputCount,
    required this.elapsed,
  });

  final String phaseName;
  final int inputCount;
  final int outputCount;
  final Duration elapsed;

  @override
  String toString() =>
      '$phaseName: $inputCount → $outputCount (${elapsed.inMicroseconds}μs)';
}

/// [executeWithTiming]의 반환 타입.
///
/// [scores]는 [RecommendRecipes.execute]와 동일한 결과이며,
/// [phases]에 단계별 타이밍 정보가 담깁니다.
class TimedRecommendationResult {
  const TimedRecommendationResult({
    required this.scores,
    required this.phases,
  });

  final List<RecipeScore> scores;
  final List<RecommendationPhaseStats> phases;

  Duration get totalElapsed =>
      phases.fold(Duration.zero, (sum, p) => sum + p.elapsed);
}

/// Use case that recommends recipes using a priority-tier based algorithm.
///
/// Sorting formula (lexicographic, 3-key):
///   1st: nutritionTier ASC  (lower tier = better nutrition balance)
///   2nd: healthScore DESC   (only meaningful when health conditions exist)
///   3rd: matchingScore DESC (fridge ingredient coverage)
///
/// Filtering order:
///   1. Meal type filter
///   2. Allergy filter (HealthProfile.allergies keyword match)
///   3. Dietary preference filter (HealthProfile.dietaryPreferences)
///   4. Health restriction filter (HealthRestriction list)
class RecommendRecipes {
  // ---------------------------------------------------------------------------
  // Filter constants
  // ---------------------------------------------------------------------------

  /// Maps allergy type keys to Korean ingredient name keywords.
  /// 키는 DB allergens 테이블의 key 값과 일치해야 합니다.
  static const _allergyKeywords = <String, List<String>>{
    'dairy':     ['우유', '치즈', '버터', '크림', '요거트', '유청', '아이스크림'],
    'gluten':    ['밀가루', '빵가루', '파스타', '면', '보리', '귀리', '라면'],
    'nuts':      ['아몬드', '호두', '캐슈', '피스타치오', '마카다미아', '잣', '해바라기씨'],
    'peanuts':   ['땅콩', '피넛버터', '땅콩기름'],
    'eggs':      ['달걀', '계란', '마요네즈'],
    'shellfish': ['새우', '게', '가재', '랍스터', '크릴'],
    'fish':      ['고등어', '참치', '연어', '대구', '멸치', '어묵', '명태', '광어'],
    // 'seafood'은 shellfish + fish를 포괄하는 DB 키
    'seafood':   ['새우', '게', '오징어', '조개', '홍합', '굴', '전복', '해삼'],
    'soy':       ['두부', '된장', '간장', '두유', '콩', '청국장', '미소'],
    'wheat':     ['밀', '밀가루', '빵', '국수', '파스타', '크래커'],
  };

  /// Ingredient keywords excluded for vegetarian diet.
  static const _vegetarianExcludes = [
    '돼지고기', '소고기', '닭고기', '오리고기', '양고기',
    '베이컨', '햄', '소시지', '참치', '연어', '멸치',
  ];

  /// Ingredient keywords excluded for vegan diet (superset of vegetarian).
  static const _veganExcludes = [
    '돼지고기', '소고기', '닭고기', '오리고기', '양고기',
    '베이컨', '햄', '소시지', '참치', '연어', '멸치',
    '달걀', '계란', '우유', '치즈', '버터', '크림', '꿀',
  ];

  // ---------------------------------------------------------------------------
  // Public API
  // ---------------------------------------------------------------------------

  /// Recommends recipes sorted by nutrition tier, health score, and matching.
  ///
  /// When [fridgeOnly] is true, only recipes whose every required ingredient
  /// is available in [fridgeItems] are returned.
  ///
  /// Returns at most [limit] results after all filtering and sorting.
  List<RecipeScore> execute({
    required List<Recipe> allRecipes,
    required List<FridgeItem> fridgeItems,
    HealthProfile? healthProfile,
    List<HealthRestriction> healthRestrictions = const [],
    String? mealType,
    int limit = 10,
    bool fridgeOnly = false,
  }) {
    debugPrint(
      '[ReFeco][UseCase] RecommendRecipes: total=${allRecipes.length} '
      'fridge=${fridgeItems.length} mealType=$mealType '
      'hasProfile=${healthProfile != null} '
      'allergies=${healthProfile?.allergies} '
      'dietary=${healthProfile?.dietaryPreferences} '
      'conditions=${healthProfile?.healthConditions} '
      'limit=$limit',
    );

    final availableIds = fridgeItems.map((e) => e.ingredientId).toSet();

    // Step 1: Meal type filter
    var filtered = allRecipes;
    if (mealType != null) {
      developer.Timeline.startSync('ReFeco.RecommendRecipes.MealTypeFilter');
      final before = filtered.length;
      filtered = filtered.where((r) => r.mealTypes.contains(mealType)).toList();
      developer.Timeline.finishSync();
      debugPrint(
        '[ReFeco][UseCase] RecommendRecipes meal-type filter ($mealType): '
        '$before → ${filtered.length}',
      );
    }

    // Step 2: Allergy filter
    if (healthProfile != null) {
      developer.Timeline.startSync('ReFeco.RecommendRecipes.AllergyFilter');
      final before = filtered.length;
      filtered = _filterByAllergies(filtered, healthProfile.allergies);
      developer.Timeline.finishSync();
      debugPrint(
        '[ReFeco][UseCase] RecommendRecipes allergy filter '
        '(${healthProfile.allergies}): $before → ${filtered.length}',
      );
    }

    // Step 3: Dietary preference filter
    if (healthProfile != null) {
      developer.Timeline.startSync('ReFeco.RecommendRecipes.DietaryFilter');
      final before = filtered.length;
      filtered = _filterByDietaryPreferences(
        filtered,
        healthProfile.dietaryPreferences,
        healthProfile.healthConditions,
      );
      developer.Timeline.finishSync();
      debugPrint(
        '[ReFeco][UseCase] RecommendRecipes dietary filter '
        '(${healthProfile.dietaryPreferences}): $before → ${filtered.length}',
      );
    }

    // Step 4: Health restriction filter
    if (healthRestrictions.isNotEmpty) {
      developer.Timeline.startSync('ReFeco.RecommendRecipes.RestrictionFilter');
      final before = filtered.length;
      filtered = _filterByHealthRestrictions(filtered, healthRestrictions);
      developer.Timeline.finishSync();
      debugPrint(
        '[ReFeco][UseCase] RecommendRecipes restriction filter: '
        '$before → ${filtered.length}',
      );
    }

    // Step 5: Fridge-only filter — when enabled, only recipes where every
    //         required ingredient is available in the fridge are kept.
    if (fridgeOnly) {
      developer.Timeline.startSync('ReFeco.RecommendRecipes.FridgeOnlyFilter');
      final availableNames = fridgeItems
          .map((e) => (e.ingredient?.name ?? '').toLowerCase().trim())
          .where((n) => n.isNotEmpty)
          .toSet();

      final before = filtered.length;
      filtered = filtered.where((recipe) {
        final required =
            recipe.ingredients.where((i) => !i.isOptional).toList();
        if (required.isEmpty) return true;
        return required.every((ingredient) {
          final name = (ingredient.ingredientName ?? '').toLowerCase().trim();
          return availableNames.contains(name);
        });
      }).toList();
      developer.Timeline.finishSync();

      debugPrint(
        '[ReFeco][UseCase] RecommendRecipes fridge-only filter: '
        '$before → ${filtered.length}',
      );
    }

    // Step 6: Score each candidate recipe
    developer.Timeline.startSync('ReFeco.RecommendRecipes.Scoring');
    final scored = filtered.map((recipe) {
      final tier     = _calcNutritionTier(recipe, healthProfile);
      final health   = healthProfile != null
          ? _calcHealthScore(recipe, healthProfile)
          : 1.0;
      final matching = _calcMatchingScore(recipe, availableIds);

      return RecipeScore(
        recipe: recipe,
        nutritionTier: tier,
        healthScore: health,
        matchingScore: matching,
      );
    }).toList();
    developer.Timeline.finishSync();

    // Step 7: Lexicographic sort — tier ASC, healthScore DESC, matchingScore DESC
    developer.Timeline.startSync('ReFeco.RecommendRecipes.Sorting');
    scored.sort((a, b) {
      if (a.nutritionTier != b.nutritionTier) {
        return a.nutritionTier.compareTo(b.nutritionTier);
      }
      if ((b.healthScore - a.healthScore).abs() > 0.001) {
        return b.healthScore.compareTo(a.healthScore);
      }
      return b.matchingScore.compareTo(a.matchingScore);
    });
    developer.Timeline.finishSync();

    final result = scored.take(limit).toList();

    if (result.isNotEmpty) {
      debugPrint(
        '[ReFeco][UseCase] RecommendRecipes success: ${result.length} recipes '
        '(top: "${result.first.recipe.name}" '
        'tier=${result.first.nutritionTier} '
        'health=${result.first.healthScore.toStringAsFixed(2)} '
        'matching=${result.first.matchingScore.toStringAsFixed(2)})',
      );
    } else {
      debugPrint(
        '[ReFeco][UseCase] RecommendRecipes no results: '
        'candidates=${allRecipes.length} mealType=$mealType '
        'after all filters=${filtered.length}',
      );
    }

    return result;
  }

  // ---------------------------------------------------------------------------
  // Timed execution (for benchmarking / testing)
  // ---------------------------------------------------------------------------

  /// [execute]와 동일한 추천 로직을 수행하되, 각 단계의 소요 시간을
  /// [TimedRecommendationResult.phases]에 담아 반환합니다.
  ///
  /// 성능 측정·벤치마크 테스트 용도로 사용하며, 프로덕션 UI에서는
  /// 일반 [execute]를 사용하세요.
  TimedRecommendationResult executeWithTiming({
    required List<Recipe> allRecipes,
    required List<FridgeItem> fridgeItems,
    HealthProfile? healthProfile,
    List<HealthRestriction> healthRestrictions = const [],
    String? mealType,
    int limit = 10,
    bool fridgeOnly = false,
  }) {
    final phases = <RecommendationPhaseStats>[];
    final sw = Stopwatch();
    final availableIds = fridgeItems.map((e) => e.ingredientId).toSet();

    // Phase 1: Meal type filter
    var filtered = allRecipes;
    if (mealType != null) {
      sw
        ..reset()
        ..start();
      final before = filtered.length;
      filtered =
          filtered.where((r) => r.mealTypes.contains(mealType)).toList();
      phases.add(RecommendationPhaseStats(
        phaseName: 'mealType',
        inputCount: before,
        outputCount: filtered.length,
        elapsed: sw.elapsed,
      ));
    }

    // Phase 2: Allergy filter
    if (healthProfile != null) {
      sw
        ..reset()
        ..start();
      final before = filtered.length;
      filtered = _filterByAllergies(filtered, healthProfile.allergies);
      phases.add(RecommendationPhaseStats(
        phaseName: 'allergy',
        inputCount: before,
        outputCount: filtered.length,
        elapsed: sw.elapsed,
      ));
    }

    // Phase 3: Dietary preference filter
    if (healthProfile != null) {
      sw
        ..reset()
        ..start();
      final before = filtered.length;
      filtered = _filterByDietaryPreferences(
        filtered,
        healthProfile.dietaryPreferences,
        healthProfile.healthConditions,
      );
      phases.add(RecommendationPhaseStats(
        phaseName: 'dietary',
        inputCount: before,
        outputCount: filtered.length,
        elapsed: sw.elapsed,
      ));
    }

    // Phase 4: Health restriction filter
    if (healthRestrictions.isNotEmpty) {
      sw
        ..reset()
        ..start();
      final before = filtered.length;
      filtered = _filterByHealthRestrictions(filtered, healthRestrictions);
      phases.add(RecommendationPhaseStats(
        phaseName: 'restriction',
        inputCount: before,
        outputCount: filtered.length,
        elapsed: sw.elapsed,
      ));
    }

    // Phase 5: Fridge-only filter
    if (fridgeOnly) {
      sw
        ..reset()
        ..start();
      final availableNames = fridgeItems
          .map((e) => (e.ingredient?.name ?? '').toLowerCase().trim())
          .where((n) => n.isNotEmpty)
          .toSet();
      final before = filtered.length;
      filtered = filtered.where((recipe) {
        final required =
            recipe.ingredients.where((i) => !i.isOptional).toList();
        if (required.isEmpty) return true;
        return required.every((i) => availableNames
            .contains((i.ingredientName ?? '').toLowerCase().trim()));
      }).toList();
      phases.add(RecommendationPhaseStats(
        phaseName: 'fridgeOnly',
        inputCount: before,
        outputCount: filtered.length,
        elapsed: sw.elapsed,
      ));
    }

    // Phase 6: Scoring
    sw
      ..reset()
      ..start();
    final scored = filtered.map((recipe) {
      return RecipeScore(
        recipe: recipe,
        nutritionTier: _calcNutritionTier(recipe, healthProfile),
        healthScore: healthProfile != null
            ? _calcHealthScore(recipe, healthProfile)
            : 1.0,
        matchingScore: _calcMatchingScore(recipe, availableIds),
      );
    }).toList();
    phases.add(RecommendationPhaseStats(
      phaseName: 'scoring',
      inputCount: filtered.length,
      outputCount: scored.length,
      elapsed: sw.elapsed,
    ));

    // Phase 7: Sorting
    sw
      ..reset()
      ..start();
    scored.sort((a, b) {
      if (a.nutritionTier != b.nutritionTier) {
        return a.nutritionTier.compareTo(b.nutritionTier);
      }
      if ((b.healthScore - a.healthScore).abs() > 0.001) {
        return b.healthScore.compareTo(a.healthScore);
      }
      return b.matchingScore.compareTo(a.matchingScore);
    });
    phases.add(RecommendationPhaseStats(
      phaseName: 'sorting',
      inputCount: scored.length,
      outputCount: scored.length,
      elapsed: sw.elapsed,
    ));

    return TimedRecommendationResult(
      scores: scored.take(limit).toList(),
      phases: phases,
    );
  }

  // ---------------------------------------------------------------------------
  // Nutrition tier
  // ---------------------------------------------------------------------------

  /// Calculates the nutrition tier for a recipe against per-meal targets.
  ///
  /// Uses personalised TDEE targets when [profile] has weight and height,
  /// otherwise falls back to [NutritionConstants] fixed daily values.
  ///
  /// A single meal target is daily goal / 3; the acceptable range is 60%–140%
  /// of that target. Returns 0–3 based on how many of 5 nutrients pass.
  int _calcNutritionTier(Recipe recipe, HealthProfile? profile) {
    final nutrition = recipe.nutritionInfo;
    if (nutrition == null) return 3;

    final double dailyCalories;
    final double dailyCarbs;
    final double dailyProtein;
    final double dailyFat;
    final double dailyFiber;

    if (profile != null &&
        profile.weightKg != null &&
        profile.heightCm != null) {
      final tdee   = _computeTdee(profile);
      dailyCalories = tdee;
      dailyCarbs    = (tdee * 0.50) / 4;
      dailyProtein  = (profile.weightKg! * 0.8).clamp(50.0, double.infinity);
      dailyFat      = (tdee * 0.30) / 9;
      dailyFiber    = profile.age >= 50 ? 21.0 : 28.0;
    } else {
      dailyCalories = NutritionConstants.dailyCalories;
      dailyCarbs    = NutritionConstants.dailyCarbohydrates;
      dailyProtein  = NutritionConstants.dailyProtein;
      dailyFat      = NutritionConstants.dailyFat;
      dailyFiber    = NutritionConstants.dailyFiber;
    }

    // Acceptable range: 60%–140% of the per-meal (daily / 3) target.
    bool inRange(double actual, double daily) {
      final meal = daily / 3;
      return actual >= meal * 0.6 && actual <= meal * 1.4;
    }

    final checks = [
      inRange(nutrition.calories,      dailyCalories),
      inRange(nutrition.carbohydrates, dailyCarbs),
      inRange(nutrition.protein,       dailyProtein),
      inRange(nutrition.fat,           dailyFat),
      inRange(nutrition.fiber,         dailyFiber),
    ];

    final passCount = checks.where((v) => v).length;

    if (passCount == 5) return 0;
    if (passCount >= 3) return 1;
    if (passCount >= 1) return 2;
    return 3;
  }

  // ---------------------------------------------------------------------------
  // Health score
  // ---------------------------------------------------------------------------

  /// Calculates a health condition suitability score (0.0–1.0).
  ///
  /// 고혈압·당뇨·고지혈·신장 질환은 GenerateMealPlan의 일일 영양 예산 필터에서
  /// 절대 상한선으로 처리되므로 여기서는 보정치를 적용하지 않습니다.
  ///
  /// 빈혈(anemia)은 최솟값 요건(철분 ≥ 권장량)이므로 일일 예산 필터로
  /// 처리할 수 없어 소프트 스코어로만 유도합니다.
  double _calcHealthScore(Recipe recipe, HealthProfile profile) {
    final nutrition = recipe.nutritionInfo;
    if (nutrition == null) return 1.0;

    final conditions = profile.healthConditions;
    if (conditions.isEmpty) return 1.0;

    double score = 1.0;

    // 빈혈만 소프트 스코어 적용 (최솟값 유도)
    if (conditions.contains('anemia')) {
      if (nutrition.iron < 2) {
        score -= 0.2;
      } else if (nutrition.iron > 4) {
        score += 0.2;
      }
    }

    // 그 외 조건(hypertension, diabetes, hyperlipidemia, kidney_disease)은
    // GenerateMealPlan._isWithinDailyBudget에서 일일 하드 한도로 처리됩니다.

    return score.clamp(0.0, 1.0);
  }

  // ---------------------------------------------------------------------------
  // Matching score
  // ---------------------------------------------------------------------------

  /// Calculates how well the fridge contents match the recipe's ingredients.
  ///
  /// Required ingredients carry 60% weight; optional ingredients carry 40%.
  double _calcMatchingScore(Recipe recipe, Set<String> availableIds) {
    if (recipe.ingredients.isEmpty) return 0.0;

    final required = recipe.ingredients.where((i) => !i.isOptional).toList();
    final optional = recipe.ingredients.where((i) => i.isOptional).toList();

    double score = 0.0;

    // Required ingredients: 60% weight
    if (required.isNotEmpty) {
      final matched = required
          .where((i) => availableIds.contains(i.ingredientId))
          .length;
      score += (matched / required.length) * 0.6;
    } else {
      score += 0.6;
    }

    // Optional ingredients: 40% weight
    if (optional.isNotEmpty) {
      final matched = optional
          .where((i) => availableIds.contains(i.ingredientId))
          .length;
      score += (matched / optional.length) * 0.4;
    } else {
      score += 0.4;
    }

    return score.clamp(0.0, 1.0);
  }

  // ---------------------------------------------------------------------------
  // TDEE computation
  // ---------------------------------------------------------------------------

  /// Computes Total Daily Energy Expenditure using Mifflin-St Jeor formula.
  ///
  /// Requires [profile.weightKg] and [profile.heightCm] to be non-null.
  double _computeTdee(HealthProfile profile) {
    final w = profile.weightKg!;
    final h = profile.heightCm!;
    final a = profile.age;

    final bmr = profile.gender == 'female'
        ? 10 * w + 6.25 * h - 5 * a - 161
        : 10 * w + 6.25 * h - 5 * a + 5;

    final multiplier = switch (profile.activityLevel) {
      'sedentary'  => 1.2,
      'light'      => 1.375,
      'active'     => 1.725,
      'very_active'=> 1.9,
      _            => 1.55,
    };

    return bmr * multiplier;
  }

  // ---------------------------------------------------------------------------
  // Filter helpers
  // ---------------------------------------------------------------------------

  /// Removes recipes that contain any ingredient matching a user allergy keyword.
  List<Recipe> _filterByAllergies(
    List<Recipe> recipes,
    List<String> allergies,
  ) {
    if (allergies.isEmpty) return recipes;
    return recipes.where((recipe) {
      for (final allergy in allergies) {
        final keywords = _allergyKeywords[allergy] ?? [];
        for (final ingredient in recipe.ingredients) {
          final name = (ingredient.ingredientName ?? '').toLowerCase();
          if (keywords.any((kw) => name.contains(kw))) return false;
        }
      }
      return true;
    }).toList();
  }

  /// Keyword list for halal diet (pork/alcohol-containing ingredients).
  static const _halalExcludes = [
    '돼지고기', '삼겹살', '베이컨', '햄', '소시지', '라드',
    '맥주', '와인', '소주', '청주', '막걸리', '술',
  ];

  /// Keyword list for gluten-free diet.
  static const _glutenFreeExcludes = [
    '밀가루', '밀', '빵가루', '빵', '파스타', '국수', '라면', '보리', '귀리',
  ];

  /// Removes recipes that violate any dietary preference rule.
  ///
  /// Supported preferences: vegetarian, vegan, halal, low_carb, low_sodium,
  /// low_fat, high_protein, gluten_free.
  /// [conditions] is accepted by signature but not currently used in logic.
  List<Recipe> _filterByDietaryPreferences(
    List<Recipe> recipes,
    List<String> prefs,
    List<String> conditions,
  ) {
    if (prefs.isEmpty) return recipes;
    return recipes.where((recipe) {
      for (final pref in prefs) {
        switch (pref) {
          case 'vegetarian':
            if (_hasIngredient(recipe, _vegetarianExcludes)) return false;
          case 'vegan':
            if (_hasIngredient(recipe, _veganExcludes)) return false;
          case 'halal':
            if (_hasIngredient(recipe, _halalExcludes)) return false;
          case 'low_carb':
            final carbs = recipe.nutritionInfo?.carbohydrates ?? 0;
            if (carbs > 50) return false;
          case 'low_sodium':
            final sodium = recipe.nutritionInfo?.sodium ?? 0;
            if (sodium > 600) return false;
          case 'low_fat':
            final fat = recipe.nutritionInfo?.fat ?? 0;
            if (fat > 30) return false;
          case 'high_protein':
            final protein = recipe.nutritionInfo?.protein ?? 0;
            if (protein < 25) return false;
          case 'gluten_free':
            if (_hasIngredient(recipe, _glutenFreeExcludes)) return false;
        }
      }
      return true;
    }).toList();
  }

  /// Returns true if any ingredient in [recipe] matches a keyword in [keywords].
  bool _hasIngredient(Recipe recipe, List<String> keywords) {
    for (final ingredient in recipe.ingredients) {
      final name = ingredient.ingredientName ?? '';
      if (keywords.any((kw) => name.contains(kw))) return true;
    }
    return false;
  }

  /// Removes recipes that exceed any enabled health restriction nutrient limit.
  List<Recipe> _filterByHealthRestrictions(
    List<Recipe> recipes,
    List<HealthRestriction> restrictions,
  ) {
    return recipes.where((recipe) {
      final nutrition = recipe.nutritionInfo;
      if (nutrition == null) return true;

      for (final restriction in restrictions) {
        if (!restriction.isEnabled) continue;
        final value = _getNutrientValue(nutrition, restriction.nutrientKey);
        if (value > restriction.maxDailyValue) return false;
      }
      return true;
    }).toList();
  }

  /// Retrieves a nutrient value from a nutrition info object by key string.
  double _getNutrientValue(dynamic nutrition, String key) {
    switch (key) {
      case 'sodium':
        return nutrition.sodium as double;
      case 'sugar':
        return nutrition.sugar as double;
      case 'fat':
        return nutrition.fat as double;
      case 'saturatedFat':
        return nutrition.saturatedFat as double;
      case 'cholesterol':
        return nutrition.cholesterol as double;
      case 'carbohydrates':
        return nutrition.carbohydrates as double;
      case 'protein':
        return nutrition.protein as double;
      case 'potassium':
        return nutrition.potassium as double;
      default:
        return 0.0;
    }
  }
}
