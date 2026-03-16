import 'dart:convert';

import 'package:flutter/services.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../../../core/providers/core_providers.dart';
import '../../../meal_plan/presentation/providers/meal_plan_providers.dart';
import '../../../recipe/presentation/providers/recipe_providers.dart';
import '../../data/repositories/builtin_price_repository_impl.dart';
import '../../domain/entities/budget_entities.dart';
import '../../domain/repositories/price_repository.dart';

part 'budget_providers.g.dart';

/// SharedPreferences key for the daily budget limit.
const _kDailyBudgetLimit = 'daily_budget_limit';

/// Fallback estimated price per 100 g when no price data is found (KRW).
const _kFallbackPricePer100 = 500.0;

// ---------------------------------------------------------------------------
// Unit conversion helpers (공개 함수 — shopping_list 등에서도 사용)
// ---------------------------------------------------------------------------

/// 단위 문자열에서 괄호 수식어를 제거하고 표준 단위명으로 변환합니다.
///
/// 예) '개 (큰것)' → '개',  '큰술 (보다적게)' → '큰술',  'Ts' → '큰술'
/// shopping_list_providers에서도 사용됩니다.
String budgetNormalizeUnit(String unit) {
  // 괄호 수식어 제거: '개 (큰것)' → '개'
  final raw = unit.trim();
  final base = raw.contains('(')
      ? raw.substring(0, raw.indexOf('(')).trim()
      : raw;

  return switch (base) {
    // ── 큰술 동의어 ─────────────────────────────────
    'T' || 'Tbsp' || 'tbsp' || 'Ts' => '큰술',
    '숟가락' || '스푼' || '숟갈'       => '큰술',
    // ── 작은술 동의어 ───────────────────────────────
    't' || 'tsp' || '티스푼'          => '작은술',
    // ── 개 동의어 (ea/pc 계열) ──────────────────────
    'ea' || 'pc' || 'pcs'            => '개',
    // ── 컵 동의어 ───────────────────────────────────
    'cups' || 'cup'                   => '컵',
    // ── 봉지 동의어 ─────────────────────────────────
    '봉'                              => '봉지',
    // ── 그 외는 원본 유지 ─────────────────────────────
    _                                 => base,
  };
}

/// [quantity] [unit]을 그램(또는 ml)으로 환산합니다.
///
/// 변환 우선순위:
///   1. g / ml → 그대로 반환
///   2. 고정 조리 계량 단위 (큰술=15g, 작은술=5g, 컵=200g 등)
///   3. 재료별 gramsPerUnit 맵 (정규화 단위 → 원본 단위 순 조회)
///   4. 일반 단위 정적 폴백 (줌=50g, 단=150g 등)
///
/// shopping_list_providers에서도 사용됩니다.
double? budgetToGrams(
    double quantity, String unit, Map<String, double> gramsPerUnit) {
  final norm = budgetNormalizeUnit(unit);

  // 1. 계량 단위
  if (norm == 'g' || norm == 'ml') return quantity;

  // 2. 고정 조리 계량 단위 (국제 표준값)
  switch (norm) {
    case '큰술':
      return quantity * 15;
    case '작은술':
      return quantity * 5;
    case '컵':
    case '종이컵':
      return quantity * 200;
    case '공기':
      return quantity * 200;
    case '꼬집':
      return quantity * 0.3;
    case '잔':
      return quantity * 100;
    case 'kg':
      return quantity * 1000;
    case 'mg':
      return quantity / 1000;
  }

  // 3. 재료별 gramsPerUnit 맵 (정규화 단위 먼저, 원본 단위 폴백)
  final gpuNorm = gramsPerUnit[norm];
  if (gpuNorm != null && gpuNorm > 0) return quantity * gpuNorm;

  // 원본 단위(정규화 전)로도 조회 — '마리', '알' 등 aliases가 gpu에 있을 때
  final raw = unit.trim().contains('(')
      ? unit.trim().substring(0, unit.trim().indexOf('(')).trim()
      : unit.trim();
  if (raw != norm) {
    final gpuRaw = gramsPerUnit[raw];
    if (gpuRaw != null && gpuRaw > 0) return quantity * gpuRaw;
  }

  // 4. 일반 단위 정적 폴백 (재료별 gramsPerUnit이 없을 때)
  switch (norm) {
    case '줌':
      return quantity * 50;
    case '주먹':
      return quantity * 80;
    case '줄기':
    case '뿌리':
    case '줄':
      return quantity * 30;
    case '단':
    case '다발':
      return quantity * 150;
    case '포기':
      return quantity * 300;
    case '통':
      return quantity * 800;
    case '송이':
      return quantity * 300;
    case '조각':
      return quantity * 10;
    case '장':
      return quantity * 20;
    case '봉지':
      return quantity * 150;
    case '팩':
      return quantity * 200;
    case '캔':
      return quantity * 150;
    case '마리':
      return quantity * 100;
    case '알':
      return quantity * 5;
    case '인분':
      return quantity * 200;
    case '그릇':
    case '밥그릇':
      return quantity * 300;
    case '모':
      return quantity * 300;
    // 극소량 표현
    case '약간':
    case '소량':
    case '조금':
    case '적당량':
    case '적당히':
    case '살짝':
    case '넉넉히':
    case '양껏':
    case '취향껏':
    case '톡':
    case '톡톡':
    case '솔솔':
    case '솔솔솔':
    case '소소히':
    case '송송':
      return quantity > 0 ? quantity * 2 : 2;
  }

  return null;
}

/// 재료 원가를 계산합니다.
///
/// 레시피 단위(recipeUnit)와 가격 단위(price.unit)가 같으면 직접 계산하고,
/// 다르면 gramsPerUnit을 통해 그램으로 환산 후 계산합니다.
/// 변환 불가능한 경우 단순 직접 계산(추정값)으로 폴백합니다.
///
/// shopping_list_providers에서도 사용됩니다.
double calculateIngredientCost({
  required double quantity,
  required String recipeUnit,
  required IngredientPrice price,
  required Map<String, double> gramsPerUnit,
}) {
  final normRecipe = budgetNormalizeUnit(recipeUnit);
  final normPrice  = budgetNormalizeUnit(price.unit);

  // 단위가 같으면 직접 계산
  if (normRecipe == normPrice) {
    return (quantity / price.unitSize) * price.pricePerUnit;
  }

  // 단위가 다르면 그램 기준으로 환산
  final recipeGrams    = budgetToGrams(quantity,        recipeUnit, gramsPerUnit);
  final priceUnitGrams = budgetToGrams(price.unitSize,  price.unit, gramsPerUnit);

  if (recipeGrams != null && priceUnitGrams != null && priceUnitGrams > 0) {
    return (recipeGrams / priceUnitGrams) * price.pricePerUnit;
  }

  // 변환 불가 → 직접 계산(추정)
  return (quantity / price.unitSize) * price.pricePerUnit;
}

double _calculateIngredientCost({
  required double quantity,
  required String recipeUnit,
  required IngredientPrice price,
  required Map<String, double> gramsPerUnit,
}) =>
    calculateIngredientCost(
      quantity: quantity,
      recipeUnit: recipeUnit,
      price: price,
      gramsPerUnit: gramsPerUnit,
    );

// ---------------------------------------------------------------------------
// JSON price data loader
// ---------------------------------------------------------------------------

/// `assets/data/ingredients.json`에서 재료별 단위-그램 환산 맵을 로드합니다.
///
/// 반환 형태: { 재료명 → { 단위 → 그램수 } }
/// 예) { '밥' → { '공기': 200.0, 'g': 1.0 }, '당근' → { '개': 150.0, 'g': 1.0 }, ... }
@riverpod
Future<Map<String, Map<String, double>>> ingredientGramsPerUnitMap(
    IngredientGramsPerUnitMapRef ref) async {
  final jsonStr =
      await rootBundle.loadString('assets/data/ingredients.json');
  final list = jsonDecode(jsonStr) as List<dynamic>;
  final result = <String, Map<String, double>>{};
  for (final item in list) {
    final name = item['name'] as String;
    final rawMap = item['gramsPerUnit'];
    if (rawMap is Map) {
      result[name] = {
        for (final e in rawMap.entries)
          (e.key as String): (e.value as num).toDouble(),
      };
    }
  }
  return result;
}

/// Loads `assets/data/ingredient_prices.json` and returns a lookup map.
///
/// Keys are the exact ingredient names from `assets/data/ingredients.json`.
/// Values are (pricePerUnit, unit, unitSize) tuples.
@riverpod
Future<Map<String, (double, String, double)>> ingredientPricesJson(
    IngredientPricesJsonRef ref) async {
  final jsonStr =
      await rootBundle.loadString('assets/data/ingredient_prices.json');
  final list = jsonDecode(jsonStr) as List<dynamic>;
  return {
    for (final item in list)
      (item['name'] as String): (
        (item['pricePerUnit'] as num).toDouble(),
        item['unit'] as String,
        (item['unitSize'] as num).toDouble(),
      )
  };
}

// ---------------------------------------------------------------------------
// Repository provider
// ---------------------------------------------------------------------------

/// Provides the active [PriceRepository] implementation.
///
/// Reads price defaults from `assets/data/ingredient_prices.json` (keyed by
/// the exact ingredient names from `ingredients.json`) and merges user-defined
/// overrides from the local Drift database on top.
///
/// To swap to a remote implementation in the future, change only this provider.
@riverpod
Future<PriceRepository> priceRepository(PriceRepositoryRef ref) async {
  final db = ref.watch(appDatabaseProvider);
  final pricesMap = await ref.watch(ingredientPricesJsonProvider.future);
  return BuiltinPriceRepositoryImpl(db.priceDao, pricesMap);
}

// ---------------------------------------------------------------------------
// Ingredient prices
// ---------------------------------------------------------------------------

/// Returns the merged list of all ingredient prices (JSON defaults + DB overrides).
@riverpod
Future<List<IngredientPrice>> ingredientPrices(IngredientPricesRef ref) async {
  final repo = await ref.watch(priceRepositoryProvider.future);
  return repo.getAllPrices();
}

// ---------------------------------------------------------------------------
// Recipe cost calculation
// ---------------------------------------------------------------------------

/// Calculates the total ingredient cost for the recipe identified by [recipeId].
///
/// Calculation formula per ingredient:
///   cost = requiredQuantity / unitSize * pricePerUnit
///
/// When no price data matches an ingredient, [_kFallbackPricePer100] per 100 g
/// is used and [IngredientCostItem.isEstimated] is set to true.
@riverpod
Future<RecipeCost> recipeCost(RecipeCostRef ref, String recipeId) async {
  final recipe = await ref.watch(recipeByIdProvider(recipeId).future);
  if (recipe == null) {
    return RecipeCost(
      recipeId: recipeId,
      recipeName: '',
      totalCost: 0,
      items: const [],
    );
  }

  final priceRepo = await ref.watch(priceRepositoryProvider.future);
  final gramsMap = await ref.watch(ingredientGramsPerUnitMapProvider.future);
  final costItems = <IngredientCostItem>[];

  for (final ingredient in recipe.ingredients) {
    final name = ingredient.ingredientName ?? '';
    if (name.isEmpty) continue;

    final price = await priceRepo.getPriceFor(name);

    final double unitCost;
    final bool isEstimated;

    if (price == null) {
      // No price data found; use fallback estimate of 500 KRW per 100 g.
      unitCost = (ingredient.quantity / 100.0) * _kFallbackPricePer100;
      isEstimated = true;
    } else {
      // 재료의 gramsPerUnit 맵 (단위 변환용)
      final gramsPerUnit = gramsMap[name] ?? const {};
      unitCost = _calculateIngredientCost(
        quantity: ingredient.quantity,
        recipeUnit: ingredient.unit,
        price: price,
        gramsPerUnit: gramsPerUnit,
      );
      isEstimated = false;
    }

    costItems.add(IngredientCostItem(
      ingredientName: name,
      requiredQuantity: ingredient.quantity,
      unit: ingredient.unit,
      unitCost: unitCost,
      isEstimated: isEstimated,
    ));
  }

  final totalCost = costItems.fold(0.0, (sum, item) => sum + item.unitCost);
  final hasEstimated = costItems.any((item) => item.isEstimated);

  return RecipeCost(
    recipeId: recipeId,
    recipeName: recipe.name,
    totalCost: totalCost,
    items: costItems,
    hasEstimated: hasEstimated,
  );
}

// ---------------------------------------------------------------------------
// All recipes cost map (for meal plan generation)
// ---------------------------------------------------------------------------

/// 모든 레시피에 대한 예상 비용 맵(recipeId → 원)을 반환합니다.
///
/// 식단 생성 시 가격 절약 모드에서 레시피 정렬에 활용됩니다.
@riverpod
Future<Map<String, double>> allRecipesCostMap(
    AllRecipesCostMapRef ref) async {
  final allRecipes = ref.watch(recipesProvider).valueOrNull ?? [];
  if (allRecipes.isEmpty) return {};
  final priceRepo = await ref.watch(priceRepositoryProvider.future);

  final gramsMap = await ref.watch(ingredientGramsPerUnitMapProvider.future);
  final result = <String, double>{};
  for (final recipe in allRecipes) {
    double cost = 0;
    for (final ingredient in recipe.ingredients) {
      final name = ingredient.ingredientName ?? '';
      if (name.isEmpty) continue;
      final price = await priceRepo.getPriceFor(name);
      if (price != null) {
        final gramsPerUnit = gramsMap[name] ?? const {};
        cost += _calculateIngredientCost(
          quantity: ingredient.quantity,
          recipeUnit: ingredient.unit,
          price: price,
          gramsPerUnit: gramsPerUnit,
        );
      }
    }
    result[recipe.id] = cost;
  }
  return result;
}

// ---------------------------------------------------------------------------
// Daily meal costs per plan
// ---------------------------------------------------------------------------

/// Returns a map of ISO date strings to [DailyMealCost] lists for [planId].
///
/// The map key format is 'yyyy-MM-dd' to avoid Freezed serialisation issues
/// with [DateTime] keys. Each date maps to a list of costs grouped by meal type.
@riverpod
Future<Map<String, List<DailyMealCost>>> dailyMealCosts(
    DailyMealCostsRef ref, String planId) async {
  final plan = await ref.watch(mealPlanByIdProvider(planId).future);
  if (plan == null) return {};

  // Group entries by date string then by meal type.
  final grouped = <String, Map<String, List<String>>>{};

  for (final entry in plan.entries) {
    final dateKey =
        '${entry.date.year}-${entry.date.month.toString().padLeft(2, '0')}-${entry.date.day.toString().padLeft(2, '0')}';
    grouped.putIfAbsent(dateKey, () => {});
    grouped[dateKey]!.putIfAbsent(entry.mealType, () => []);
    grouped[dateKey]![entry.mealType]!.add(entry.recipeId);
  }

  final result = <String, List<DailyMealCost>>{};

  for (final dateEntry in grouped.entries) {
    final dateKey = dateEntry.key;
    final mealGroups = dateEntry.value;
    final parts = dateKey.split('-');
    final date = DateTime(
        int.parse(parts[0]), int.parse(parts[1]), int.parse(parts[2]));

    final dailyCosts = <DailyMealCost>[];

    for (final mealEntry in mealGroups.entries) {
      final mealType = mealEntry.key;
      final recipeIds = mealEntry.value;

      final recipeCosts = <RecipeCost>[];
      for (final recipeId in recipeIds) {
        final cost = await ref.watch(recipeCostProvider(recipeId).future);
        recipeCosts.add(cost);
      }

      final mealTotal =
          recipeCosts.fold(0.0, (sum, rc) => sum + rc.totalCost);

      dailyCosts.add(DailyMealCost(
        date: date,
        mealType: mealType,
        entries: recipeCosts,
        mealTotalCost: mealTotal,
      ));
    }

    // Sort by canonical meal order.
    const mealOrder = ['breakfast', 'lunch', 'dinner', 'snack'];
    dailyCosts.sort((a, b) {
      final ai = mealOrder.indexOf(a.mealType);
      final bi = mealOrder.indexOf(b.mealType);
      return ai.compareTo(bi);
    });

    result[dateKey] = dailyCosts;
  }

  return result;
}

// ---------------------------------------------------------------------------
// Daily budget limit
// ---------------------------------------------------------------------------

/// Reads the daily budget limit from [SharedPreferences].
///
/// Returns 0.0 when no limit has been set (meaning unlimited).
@riverpod
Future<double> dailyBudgetLimit(DailyBudgetLimitRef ref) async {
  final prefs = await SharedPreferences.getInstance();
  return prefs.getDouble(_kDailyBudgetLimit) ?? 0.0;
}

// ---------------------------------------------------------------------------
// Budget notifier
// ---------------------------------------------------------------------------

/// Handles budget-related write operations.
///
/// Mutations update [SharedPreferences] or the price repository and then
/// invalidate the relevant providers so the UI rebuilds automatically.
@riverpod
class BudgetNotifier extends _$BudgetNotifier {
  @override
  AsyncValue<void> build() => const AsyncData(null);

  /// Persists [limit] as the daily budget limit in [SharedPreferences].
  ///
  /// Pass 0.0 to remove the limit.
  Future<void> setDailyBudgetLimit(double limit) async {
    state = const AsyncLoading();
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setDouble(_kDailyBudgetLimit, limit);
      ref.invalidate(dailyBudgetLimitProvider);
      print('[budget/setLimit] Daily budget limit set to ${limit.toStringAsFixed(0)} KRW');
      state = const AsyncData(null);
    } catch (e) {
      print('[budget/setLimit] ${e.runtimeType}: Failed to save budget limit: $e');
      state = AsyncError(e, StackTrace.current);
    }
  }

  /// Saves or updates a user-defined ingredient price override.
  Future<void> upsertUserPrice({
    required String ingredientName,
    required double pricePerUnit,
    required String unit,
    required double unitSize,
  }) async {
    state = const AsyncLoading();
    try {
      final repo = await ref.read(priceRepositoryProvider.future);
      await repo.upsertUserPrice(
        ingredientName: ingredientName,
        pricePerUnit: pricePerUnit,
        unit: unit,
        unitSize: unitSize,
      );
      ref.invalidate(ingredientPricesProvider);
      print('[budget/upsertPrice] Price saved for "$ingredientName": ${pricePerUnit.toStringAsFixed(0)} KRW per $unitSize$unit');
      state = const AsyncData(null);
    } catch (e) {
      print('[budget/upsertPrice] ${e.runtimeType}: Failed to save price for "$ingredientName": $e');
      state = AsyncError(e, StackTrace.current);
    }
  }

  /// Resets the user-defined price for [ingredientName] to the JSON default.
  Future<void> resetUserPrice(String ingredientName) async {
    state = const AsyncLoading();
    try {
      final repo = await ref.read(priceRepositoryProvider.future);
      await repo.resetUserPrice(ingredientName);
      ref.invalidate(ingredientPricesProvider);
      print('[budget/resetPrice] Price reset to default for "$ingredientName"');
      state = const AsyncData(null);
    } catch (e) {
      print('[budget/resetPrice] ${e.runtimeType}: Failed to reset price for "$ingredientName": $e');
      state = AsyncError(e, StackTrace.current);
    }
  }

  /// Resets all user-defined price overrides to JSON defaults.
  Future<void> resetAllUserPrices() async {
    state = const AsyncLoading();
    try {
      final repo = await ref.read(priceRepositoryProvider.future);
      await repo.resetAllUserPrices();
      ref.invalidate(ingredientPricesProvider);
      print('[budget/resetAllPrices] All user-defined prices reset to defaults');
      state = const AsyncData(null);
    } catch (e) {
      print('[budget/resetAllPrices] ${e.runtimeType}: Failed to reset all prices: $e');
      state = AsyncError(e, StackTrace.current);
    }
  }
}
