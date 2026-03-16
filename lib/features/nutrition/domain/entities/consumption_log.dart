import 'package:freezed_annotation/freezed_annotation.dart';

part 'consumption_log.freezed.dart';

/// Immutable domain entity representing a single food consumption record.
///
/// Nutrition fields are a snapshot taken at insert time (recipe values × servings),
/// so they remain stable even if the source recipe is later modified.
@freezed
class ConsumptionLog with _$ConsumptionLog {
  const factory ConsumptionLog({
    /// UUID primary key.
    required String id,

    /// Date of consumption (normalised to midnight of that day).
    required DateTime date,

    /// Meal type: breakfast / lunch / dinner / snack.
    required String mealType,

    /// Optional source recipe ID (null when entered manually without a recipe).
    String? recipeId,

    /// Display name of the food item.
    required String recipeName,

    /// Number of servings consumed.
    @Default(1.0) double servings,

    /// Optional link to the meal plan entry that created this log.
    String? mealPlanEntryId,

    // --- Nutrition snapshot (absolute values for [servings]) ---
    @Default(0.0) double calories,
    @Default(0.0) double carbohydrates,
    @Default(0.0) double protein,
    @Default(0.0) double fat,
    @Default(0.0) double fiber,
    @Default(0.0) double sugar,
    @Default(0.0) double saturatedFat,
    @Default(0.0) double sodium,
    @Default(0.0) double potassium,
    @Default(0.0) double calcium,
    @Default(0.0) double iron,
    @Default(0.0) double vitaminC,
    @Default(0.0) double cholesterol,
    @Default(0.0) double transFat,
    @Default(0.0) double zinc,
    @Default(0.0) double phosphorus,
    @Default(0.0) double vitaminA,
    @Default(0.0) double vitaminD,
    @Default(0.0) double folate,
    @Default(0.0) double vitaminB12,

    /// Wall-clock timestamp when this log was recorded.
    required DateTime loggedAt,
  }) = _ConsumptionLog;

  const ConsumptionLog._();

  /// Human-readable label for [mealType].
  String get mealTypeLabel {
    switch (mealType) {
      case 'breakfast':
        return '아침';
      case 'lunch':
        return '점심';
      case 'dinner':
        return '저녁';
      case 'snack':
        return '간식';
      default:
        return mealType;
    }
  }
}
