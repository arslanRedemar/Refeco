import '../entities/nutrition_report.dart';
import '../repositories/consumption_log_repository.dart';

/// Computes a [NutritionReport] by summing all consumption logs for [date].
///
/// Returns an empty report (all zeros) if there are no logs for that day.
class GetConsumptionNutritionByDateUseCase {
  final ConsumptionLogRepository _repository;

  GetConsumptionNutritionByDateUseCase(this._repository);

  Future<NutritionReport?> execute(DateTime date) async {
    final normalised = DateTime(date.year, date.month, date.day);
    final logs = await _repository
        .getByDateRange(normalised, normalised);

    if (logs.isEmpty) return null;

    double calories = 0, carbs = 0, protein = 0, fat = 0, fiber = 0;
    double sugar = 0, saturatedFat = 0, sodium = 0, potassium = 0;
    double calcium = 0, iron = 0, vitaminC = 0;

    for (final log in logs) {
      calories += log.calories;
      carbs += log.carbohydrates;
      protein += log.protein;
      fat += log.fat;
      fiber += log.fiber;
      sugar += log.sugar;
      saturatedFat += log.saturatedFat;
      sodium += log.sodium;
      potassium += log.potassium;
      calcium += log.calcium;
      iron += log.iron;
      vitaminC += log.vitaminC;
    }

    return NutritionReport(
      date: normalised,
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
}
