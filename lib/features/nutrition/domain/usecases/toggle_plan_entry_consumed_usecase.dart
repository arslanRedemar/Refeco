import '../../../meal_plan/domain/entities/meal_plan.dart';
import '../../../recipe/domain/entities/nutrition_info.dart';
import '../entities/consumption_log.dart';
import '../repositories/consumption_log_repository.dart';
import 'log_consumption_from_plan_usecase.dart';

/// Toggles the [isConsumed] state of a meal plan entry.
///
/// - If [currentState] is false (not yet consumed): creates a [ConsumptionLog]
///   snapshot and marks the entry as consumed.
/// - If [currentState] is true (already consumed): finds the linked log,
///   deletes it, and resets the entry's [isConsumed] flag to false.
///
/// [delete] on the repository already handles resetting [isConsumed] when a
/// linked log is removed.
class TogglePlanEntryConsumedUseCase {
  final ConsumptionLogRepository _repository;
  final LogConsumptionFromPlanUseCase _logFromPlan;

  TogglePlanEntryConsumedUseCase(this._repository, this._logFromPlan);

  Future<void> execute({
    required MealPlanEntry entry,
    required bool currentState,
    NutritionInfo? nutritionInfo,
  }) async {
    if (!currentState) {
      // Not consumed yet — create log and mark as consumed.
      await _logFromPlan.execute(
        entry: entry,
        nutritionInfo: nutritionInfo,
      );
    } else {
      // Already consumed — find the linked log and delete it.
      final existing =
          await _repository.getByMealPlanEntryId(entry.id);
      if (existing != null) {
        await _repository.delete(existing.id);
      } else {
        // No log found but flag is set — just reset the flag directly.
        await _repository.setMealPlanEntryConsumed(entry.id, false);
      }
    }
  }
}
