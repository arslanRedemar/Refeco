import '../entities/consumption_log.dart';
import '../repositories/consumption_log_repository.dart';

/// Updates an existing [ConsumptionLog] with a new [servings] count.
///
/// All nutrition values are recalculated proportionally:
/// new_value = (original_value / old_servings) × new_servings.
class UpdateConsumptionLogUseCase {
  final ConsumptionLogRepository _repository;

  UpdateConsumptionLogUseCase(this._repository);

  Future<void> execute(ConsumptionLog log, double newServings) async {
    if (newServings <= 0) return;

    // Calculate per-serving base values from the stored snapshot.
    final factor =
        log.servings > 0 ? newServings / log.servings : newServings;

    final updated = log.copyWith(
      servings: newServings,
      calories: log.calories * factor,
      carbohydrates: log.carbohydrates * factor,
      protein: log.protein * factor,
      fat: log.fat * factor,
      fiber: log.fiber * factor,
      sugar: log.sugar * factor,
      saturatedFat: log.saturatedFat * factor,
      sodium: log.sodium * factor,
      potassium: log.potassium * factor,
      calcium: log.calcium * factor,
      iron: log.iron * factor,
      vitaminC: log.vitaminC * factor,
    );

    await _repository.update(updated);
  }
}
