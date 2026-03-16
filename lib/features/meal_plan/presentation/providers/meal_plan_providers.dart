import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:uuid/uuid.dart';

import '../../../../core/providers/core_providers.dart';
import '../../../budget/presentation/providers/budget_providers.dart';
import '../../../fridge/presentation/providers/fridge_providers.dart';
import '../../../health_profile/presentation/providers/health_profile_providers.dart';
import '../../../nutrition/domain/entities/nutrition_report.dart';
import '../../../recipe/presentation/providers/recipe_providers.dart';
import '../../../shopping_list/presentation/providers/shopping_list_providers.dart';
import '../../data/repositories/meal_plan_repository_impl.dart';
import '../../domain/entities/meal_plan.dart';
import '../../domain/usecases/generate_meal_plan.dart';

part 'meal_plan_providers.g.dart';

class WeeklyMealSummary {
  final int daysWithMeals;
  final int totalDays;
  final List<bool> dailyStatus;

  const WeeklyMealSummary({
    required this.daysWithMeals,
    required this.totalDays,
    required this.dailyStatus,
  });
}

@riverpod
MealPlanRepositoryImpl mealPlanRepository(MealPlanRepositoryRef ref) {
  final db = ref.watch(appDatabaseProvider);
  return MealPlanRepositoryImpl(db.mealPlanDao, db.fridgeLeftoverDao, db.recipeDao);
}

@riverpod
Stream<List<MealPlan>> mealPlans(MealPlansRef ref) {
  final repo = ref.watch(mealPlanRepositoryProvider);
  return repo.watchAll();
}

@riverpod
Future<MealPlan?> mealPlanById(MealPlanByIdRef ref, String id) {
  final repo = ref.watch(mealPlanRepositoryProvider);
  return repo.getById(id);
}

@riverpod
Future<NutritionReport?> todayNutrition(TodayNutritionRef ref) async {
  final today = DateTime.now();
  final plansAsync = ref.watch(mealPlansProvider);
  final plans = plansAsync.valueOrNull ?? [];

  // 오늘 식단에 포함된 레시피들의 영양소 합산
  double calories = 0, carbs = 0, protein = 0, fat = 0, fiber = 0;
  double sugar = 0, saturatedFat = 0, sodium = 0, potassium = 0;
  double calcium = 0, iron = 0, vitaminC = 0;
  bool hasData = false;

  for (final plan in plans) {
    for (final entry in plan.entries) {
      final entryDate = entry.date;
      if (entryDate.year == today.year &&
          entryDate.month == today.month &&
          entryDate.day == today.day) {
        // 레시피 영양 정보 가져오기
        final recipe =
            await ref.read(recipeByIdProvider(entry.recipeId).future);
        if (recipe?.nutritionInfo != null) {
          final n = recipe!.nutritionInfo!;
          final calRatio = entry.servings;
          calories += n.calories * calRatio;
          carbs += n.carbohydrates * calRatio;
          protein += n.protein * calRatio;
          fat += n.fat * calRatio;
          fiber += n.fiber * calRatio;
          sugar += n.sugar * calRatio;
          saturatedFat += n.saturatedFat * calRatio;
          sodium += n.sodium * calRatio;
          potassium += n.potassium * calRatio;
          calcium += n.calcium * calRatio;
          iron += n.iron * calRatio;
          vitaminC += n.vitaminC * calRatio;
          hasData = true;
        }
      }
    }
  }

  if (!hasData) return null;

  return NutritionReport(
    date: today,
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
  );
}

@riverpod
WeeklyMealSummary weeklyMealSummary(WeeklyMealSummaryRef ref) {
  final now = DateTime.now();
  final weekStart = DateTime(now.year, now.month, now.day)
      .subtract(Duration(days: now.weekday - 1));

  final plans = ref.watch(mealPlansProvider).valueOrNull ?? [];

  final mealDayIndices = <int>{};
  for (final plan in plans) {
    for (final entry in plan.entries) {
      final diff = entry.date.difference(weekStart).inDays;
      if (diff >= 0 && diff < 7) {
        mealDayIndices.add(diff);
      }
    }
  }

  return WeeklyMealSummary(
    daysWithMeals: mealDayIndices.length,
    totalDays: 7,
    dailyStatus: List.generate(7, (i) => mealDayIndices.contains(i)),
  );
}

@riverpod
class MealPlanNotifier extends _$MealPlanNotifier {
  @override
  void build() {}

  Future<String> generateAndSavePlan({
    required String name,
    required DateTime startDate,
    required DateTime endDate,
    required List<String> mealTypes,
    int sideCount = 2,
    PlanGenerationMode mode = PlanGenerationMode.nutritionGreen,
    List<String> dietaryTags = const [],
  }) async {
    final repo = ref.read(mealPlanRepositoryProvider);
    final allRecipes = await ref.read(recipesProvider.future);
    final fridgeItems = ref.read(fridgeItemsProvider).valueOrNull ?? [];
    final profileWithRestrictions =
        await ref.read(activeHealthProfileProvider.future);

    final planId = const Uuid().v4();
    final fridgeOnly = await ref.read(fridgeOnlyModeProvider.future);

    // expiringFirst 모드: 3일 내 만료 재료 ID 수집
    Set<String> expiringIngredientIds = {};
    if (mode == PlanGenerationMode.expiringFirst) {
      final expiring = await ref.read(expiringItemsProvider.future);
      expiringIngredientIds =
          expiring.map((e) => e.ingredientId).toSet();
    }

    // budgetFirst 모드: 레시피 비용 맵 계산
    Map<String, double> recipeCostsMap = {};
    if (mode == PlanGenerationMode.budgetFirst) {
      recipeCostsMap =
          await ref.read(allRecipesCostMapProvider.future);
    }

    // 냉장고 남은음식·반찬 (반찬 슬롯 우선 배치)
    final fridgeLeftovers =
        ref.read(fridgeLeftoversProvider).valueOrNull ?? [];

    // DB에서 질병별 영양소 일일 상한선 로드
    final diseaseNutrientLimits = await ref
        .read(appDatabaseProvider)
        .diseaseNutrientLimitsDao
        .getAllAsMap();

    final plan = GenerateMealPlan().execute(GenerateMealPlanParams(
      planId: planId,
      planName: name,
      startDate: startDate,
      endDate: endDate,
      mealTypes: mealTypes,
      allRecipes: allRecipes,
      fridgeItems: fridgeItems,
      healthProfile: profileWithRestrictions?.profile,
      healthRestrictions: profileWithRestrictions?.restrictions ?? [],
      fridgeOnly: fridgeOnly,
      sideCount: sideCount,
      mode: mode,
      expiringIngredientIds: expiringIngredientIds,
      recipeCostsMap: recipeCostsMap,
      requiredTags: dietaryTags,
      fridgeLeftovers: fridgeLeftovers,
      diseaseNutrientLimits: diseaseNutrientLimits,
    ));

    await repo.savePlan(plan);
    ref.invalidate(mealPlansProvider);
    return planId;
  }

  Future<void> updateEntryServings(String planId, String entryId, double servings) async {
    final repo = ref.read(mealPlanRepositoryProvider);
    await repo.updateEntryServings(entryId, servings);
    ref.invalidate(mealPlanByIdProvider(planId));
    ref.invalidate(mealPlansProvider);
  }

  /// Replaces the recipe on a single meal plan entry.
  ///
  /// Looks up the [recipeId] in [recipesProvider] to pass the name and
  /// calorie count to the repository for logging, then invalidates the
  /// relevant providers so the UI rebuilds with the new recipe data.
  Future<void> updateEntryRecipe(
      String planId, String entryId, String recipeId) async {
    final repo = ref.read(mealPlanRepositoryProvider);
    final recipes = await ref.read(recipesProvider.future);
    final recipe = recipes.firstWhere(
      (r) => r.id == recipeId,
      orElse: () => throw Exception('Recipe not found: $recipeId'),
    );
    await repo.updateEntryRecipe(
      entryId,
      recipeId,
      recipe.name,
      recipe.nutritionInfo?.calories,
    );
    ref.invalidate(mealPlanByIdProvider(planId));
    ref.invalidateSelf();
  }

  /// Adds a new meal plan entry by looking up recipe info from [recipesProvider]
  /// and delegating to the repository.
  Future<void> addEntry({
    required String planId,
    required DateTime date,
    required String mealType,
    required String recipeId,
    String? dishRole,
  }) async {
    final repo = ref.read(mealPlanRepositoryProvider);
    final recipes = await ref.read(recipesProvider.future);
    final recipe = recipes.where((r) => r.id == recipeId).firstOrNull;
    await repo.addEntry(
      planId: planId,
      date: date,
      mealType: mealType,
      recipeId: recipeId,
      recipeName: recipe?.name,
      recipeCalories: recipe?.nutritionInfo?.calories,
      dishRole: dishRole,
    );
    ref.invalidate(mealPlanByIdProvider(planId));
    ref.invalidate(mealPlansProvider);
  }

  /// Deletes a single meal plan entry and refreshes the relevant providers.
  Future<void> deleteEntry(String planId, String entryId) async {
    final repo = ref.read(mealPlanRepositoryProvider);
    await repo.deleteEntry(entryId);
    ref.invalidate(mealPlanByIdProvider(planId));
    ref.invalidate(mealPlansProvider);
  }

  Future<void> deletePlan(String id) async {
    final repo = ref.read(mealPlanRepositoryProvider);
    await repo.deletePlan(id);
    ref.invalidate(mealPlansProvider);
  }

  Future<void> renamePlan(String id, String name) async {
    final repo = ref.read(mealPlanRepositoryProvider);
    await repo.renamePlan(id, name);
    ref.invalidate(mealPlansProvider);
  }

  Future<void> toggleActive(String id, bool isActive) async {
    final repo = ref.read(mealPlanRepositoryProvider);
    await repo.toggleActive(id, isActive);
    ref.invalidate(mealPlansProvider);
  }
}
