import 'package:uuid/uuid.dart';

import '../../../meal_plan/domain/entities/meal_plan.dart';
import '../../../recipe/domain/entities/nutrition_info.dart';
import '../entities/consumption_log.dart';
import '../repositories/consumption_log_repository.dart';

/// Creates a [ConsumptionLog] from a [MealPlanEntry] and marks the plan entry
/// as consumed.
///
/// The nutrition snapshot is calculated as (per-serving nutrition) × servings.
/// If [nutritionInfo] is null all nutrition fields default to 0.
class LogConsumptionFromPlanUseCase {
  final ConsumptionLogRepository _repository;

  LogConsumptionFromPlanUseCase(this._repository);

  Future<ConsumptionLog> execute({
    required MealPlanEntry entry,
    NutritionInfo? nutritionInfo,
  }) async {
    final servings = entry.servings;
    final n = nutritionInfo;

    final log = ConsumptionLog(
      id: const Uuid().v4(),
      date: DateTime(entry.date.year, entry.date.month, entry.date.day),
      mealType: entry.mealType,
      recipeId: entry.recipeId,
      recipeName: entry.recipeName ?? entry.recipeId,
      servings: servings,
      mealPlanEntryId: entry.id,
      calories: (n?.calories ?? 0.0) * servings,
      carbohydrates: (n?.carbohydrates ?? 0.0) * servings,
      protein: (n?.protein ?? 0.0) * servings,
      fat: (n?.fat ?? 0.0) * servings,
      fiber: (n?.fiber ?? 0.0) * servings,
      sugar: (n?.sugar ?? 0.0) * servings,
      saturatedFat: (n?.saturatedFat ?? 0.0) * servings,
      sodium: (n?.sodium ?? 0.0) * servings,
      potassium: (n?.potassium ?? 0.0) * servings,
      calcium: (n?.calcium ?? 0.0) * servings,
      iron: (n?.iron ?? 0.0) * servings,
      vitaminC: (n?.vitaminC ?? 0.0) * servings,
      loggedAt: DateTime.now(),
    );

    await _repository.insert(log);
    await _repository.setMealPlanEntryConsumed(entry.id, true);
    return log;
  }
}
