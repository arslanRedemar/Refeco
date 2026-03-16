import 'package:freezed_annotation/freezed_annotation.dart';

part 'budget_entities.freezed.dart';

/// Represents the price data for a single ingredient.
///
/// Combines builtin hardcoded defaults with optional user-defined overrides
/// stored in the local database.
@freezed
class IngredientPrice with _$IngredientPrice {
  const factory IngredientPrice({
    required String ingredientName,
    required double pricePerUnit,
    required String unit,
    required double unitSize,
    @Default(false) bool isUserDefined,
  }) = _IngredientPrice;
}

/// The calculated cost for a single ingredient within a recipe.
@freezed
class IngredientCostItem with _$IngredientCostItem {
  const factory IngredientCostItem({
    required String ingredientName,
    required double requiredQuantity,
    required String unit,
    required double unitCost,
    /// True when no price data was found and a fallback estimate was used.
    @Default(false) bool isEstimated,
  }) = _IngredientCostItem;
}

/// The total ingredient cost for a single recipe.
@freezed
class RecipeCost with _$RecipeCost {
  const factory RecipeCost({
    required String recipeId,
    required String recipeName,
    required double totalCost,
    required List<IngredientCostItem> items,
    /// True when at least one item used an estimated price.
    @Default(false) bool hasEstimated,
  }) = _RecipeCost;
}

/// Aggregated cost for all recipes within a specific meal type on a given date.
@freezed
class DailyMealCost with _$DailyMealCost {
  const factory DailyMealCost({
    required DateTime date,
    required String mealType,
    required List<RecipeCost> entries,
    required double mealTotalCost,
  }) = _DailyMealCost;
}
