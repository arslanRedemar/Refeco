import 'package:freezed_annotation/freezed_annotation.dart';

part 'shopping_item.freezed.dart';

/// A derived domain entity representing a single ingredient required by the
/// active meal plans.
///
/// This entity is never persisted to a database. It is calculated at runtime
/// by aggregating the ingredients across all active [MealPlan] entries,
/// de-duplicating by [ingredientName] and summing quantities.
@freezed
class ShoppingItem with _$ShoppingItem {
  const factory ShoppingItem({
    /// The canonical name of the ingredient (used as the aggregation key).
    required String ingredientName,

    /// Total quantity required across all active meal plan entries.
    required double requiredQuantity,

    /// Unit of measurement (e.g., g, ml, 개).
    required String unit,

    /// Whether the ingredient is currently available in the fridge.
    required bool inFridge,

    /// Names of the recipes that require this ingredient.
    required List<String> recipeNames,

    /// Estimated total cost in Korean Won (₩) for [requiredQuantity].
    ///
    /// Null when no price data could be found or calculated.
    double? estimatedCost,

    /// True when [estimatedCost] was calculated using the fallback price
    /// (500 KRW per 100 g) because no matching entry was found in the
    /// ingredient price database.
    @Default(false) bool isEstimated,
  }) = _ShoppingItem;
}
