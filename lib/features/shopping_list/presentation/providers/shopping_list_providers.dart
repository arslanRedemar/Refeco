import 'package:flutter/foundation.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../../budget/presentation/providers/budget_providers.dart';
import '../../../fridge/presentation/providers/fridge_providers.dart';
import '../../../meal_plan/presentation/providers/meal_plan_providers.dart';
import '../../../recipe/domain/entities/recipe.dart';
import '../../../recipe/presentation/providers/recipe_providers.dart';
import '../../domain/entities/shopping_item.dart';

part 'shopping_list_providers.g.dart';

/// SharedPreferences key for the fridge-only mode setting.
const _kFridgeOnlyMode = 'fridge_only_mode';

/// Reads the current fridge-only mode value from SharedPreferences.
///
/// Returns false by default when the key has not been set yet.
@riverpod
Future<bool> fridgeOnlyMode(FridgeOnlyModeRef ref) async {
  final prefs = await SharedPreferences.getInstance();
  return prefs.getBool(_kFridgeOnlyMode) ?? false;
}

/// Calculates the aggregated shopping list from all active meal plans.
///
/// Algorithm:
///   1. Filter [mealPlansProvider] to plans where [MealPlan.isActive] == true.
///   2. For each [MealPlanEntry.recipeId] in the active plans, fetch the
///      recipe via [recipeByIdProvider].
///   3. Collect ingredient name, quantity, and unit from each recipe's
///      ingredients list. Identical ingredient names are merged by summing
///      quantities and combining [recipeNames].
///   4. Build the set of fridge ingredient names from [fridgeItemsProvider].
///   5. Set [ShoppingItem.inFridge] based on whether the ingredient name
///      appears in the fridge name set.
@riverpod
Future<List<ShoppingItem>> shoppingList(ShoppingListRef ref) async {
  final plansAsync = ref.watch(mealPlansProvider);
  final fridgeItemsAsync = ref.watch(fridgeItemsProvider);

  final plans = plansAsync.valueOrNull ?? [];
  final fridgeItems = fridgeItemsAsync.valueOrNull ?? [];

  // Step 1: Filter to active plans only.
  final activePlans = plans.where((p) => p.isActive).toList();

  if (activePlans.isEmpty) {
    debugPrint('[shopping-list/shoppingList] No active meal plans found.');
    return [];
  }

  // Step 4: Build fridge ingredient name set (lowercased for case-insensitive
  // comparison).
  final fridgeNames = fridgeItems
      .map((item) => (item.ingredient?.name ?? '').toLowerCase().trim())
      .where((name) => name.isNotEmpty)
      .toSet();

  // Step 2 & 3: Collect and aggregate ingredients from all active plan entries.
  // Key: lowercase ingredient name; Value: accumulated data map.
  final Map<String, _IngredientAccumulator> accumulator = {};

  for (final plan in activePlans) {
    for (final entry in plan.entries) {
      Recipe? recipe;
      try {
        recipe = await ref.read(recipeByIdProvider(entry.recipeId).future);
      } catch (error) {
        debugPrint(
          '[shopping-list/shoppingList] ${error.runtimeType}: Failed to fetch '
          'recipe ${entry.recipeId} for plan ${plan.id}: $error',
        );
        continue;
      }

      if (recipe == null) {
        debugPrint(
          '[shopping-list/shoppingList] Recipe ${entry.recipeId} not found '
          'for plan ${plan.id}, skipping.',
        );
        continue;
      }

      for (final ingredient in recipe.ingredients) {
        final name = (ingredient.ingredientName ?? '').trim();
        if (name.isEmpty) continue;

        final key = name.toLowerCase();
        if (accumulator.containsKey(key)) {
          accumulator[key]!.totalQuantity += ingredient.quantity;
          if (!accumulator[key]!.recipeNames.contains(recipe.name)) {
            accumulator[key]!.recipeNames.add(recipe.name);
          }
        } else {
          accumulator[key] = _IngredientAccumulator(
            displayName: name,
            totalQuantity: ingredient.quantity,
            unit: ingredient.unit,
            recipeNames: [recipe.name],
          );
        }
      }
    }
  }

  // Step 5: Fetch price repository + gramsPerUnit 맵으로 단위 변환 포함 비용 계산.
  const kFallbackPricePer100 = 500.0; // KRW per 100 g (same as budget feature)
  final priceRepo = await ref.read(priceRepositoryProvider.future);
  final gramsMap  = await ref.read(ingredientGramsPerUnitMapProvider.future);

  final items = await Future.wait(
    accumulator.values.map((acc) async {
      final inFridge = fridgeNames.contains(acc.displayName.toLowerCase());

      final priceInfo = await priceRepo.getPriceFor(acc.displayName);
      double? estimatedCost;
      bool isEstimated = false;

      if (priceInfo != null) {
        // budget_providers의 단위 변환 로직 사용 (g/ml 환산)
        final gpuMap = gramsMap[acc.displayName] ?? const {};
        estimatedCost = calculateIngredientCost(
          quantity:    acc.totalQuantity,
          recipeUnit:  acc.unit,
          price:       priceInfo,
          gramsPerUnit: gpuMap,
        );
      } else {
        // Fallback: 500 KRW per 100 g.
        estimatedCost = (acc.totalQuantity / 100.0) * kFallbackPricePer100;
        isEstimated = true;
      }

      return ShoppingItem(
        ingredientName: acc.displayName,
        requiredQuantity: acc.totalQuantity,
        unit: acc.unit,
        inFridge: inFridge,
        recipeNames: List.unmodifiable(acc.recipeNames),
        estimatedCost: estimatedCost,
        isEstimated: isEstimated,
      );
    }),
  );

  // Sort: items not in fridge first, then by name within each group.
  items.sort((a, b) {
    if (a.inFridge != b.inFridge) {
      return a.inFridge ? 1 : -1;
    }
    return a.ingredientName.compareTo(b.ingredientName);
  });

  debugPrint(
    '[shopping-list/shoppingList] Computed ${items.length} shopping items '
    '(${items.where((i) => !i.inFridge).length} to buy, '
    '${items.where((i) => i.inFridge).length} in fridge) '
    'from ${activePlans.length} active plan(s).',
  );

  return items;
}

/// Mutable notifier that handles the fridge-only mode toggle.
///
/// Persists the value to SharedPreferences and invalidates [fridgeOnlyModeProvider]
/// and [recommendedRecipesProvider] so the UI reacts immediately.
@riverpod
class ShoppingListNotifier extends _$ShoppingListNotifier {
  @override
  void build() {}

  /// Toggles the fridge-only mode setting and persists it.
  ///
  /// Reads the current value from [fridgeOnlyModeProvider], inverts it,
  /// writes it to SharedPreferences, then invalidates the relevant providers.
  Future<void> toggleFridgeOnlyMode() async {
    final currentValue =
        await ref.read(fridgeOnlyModeProvider.future);
    final newValue = !currentValue;

    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setBool(_kFridgeOnlyMode, newValue);
      ref.invalidate(fridgeOnlyModeProvider);
      ref.invalidate(recommendedRecipesProvider);
      debugPrint(
        '[shopping-list/toggleFridgeOnlyMode] Fridge-only mode set to $newValue.',
      );
    } catch (error) {
      debugPrint(
        '[shopping-list/toggleFridgeOnlyMode] ${error.runtimeType}: '
        'Failed to persist fridge-only mode: $error',
      );
      rethrow;
    }
  }
}

// ---------------------------------------------------------------------------
// Internal helper — not exported
// ---------------------------------------------------------------------------

/// Mutable accumulator used during shopping list calculation.
class _IngredientAccumulator {
  final String displayName;
  double totalQuantity;
  final String unit;
  final List<String> recipeNames;

  _IngredientAccumulator({
    required this.displayName,
    required this.totalQuantity,
    required this.unit,
    required this.recipeNames,
  });
}
