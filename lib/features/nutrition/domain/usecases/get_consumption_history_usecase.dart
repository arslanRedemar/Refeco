import '../entities/nutrition_report.dart';
import '../repositories/consumption_log_repository.dart';

/// Returns a [NutritionReport] for each day in the range [start..end].
///
/// Days with no logs produce a null entry in the returned list so callers
/// can distinguish "no data" from "zero intake".
class GetConsumptionHistoryUseCase {
  final ConsumptionLogRepository _repository;

  GetConsumptionHistoryUseCase(this._repository);

  Future<List<NutritionReport?>> execute(
      DateTime start, DateTime end) async {
    final allLogs = await _repository.getByDateRange(start, end);

    // Group logs by normalised date.
    final byDate = <DateTime, List<dynamic>>{};
    for (final log in allLogs) {
      final key = DateTime(log.date.year, log.date.month, log.date.day);
      byDate.putIfAbsent(key, () => []).add(log);
    }

    final result = <NutritionReport?>[];
    var current = DateTime(start.year, start.month, start.day);
    final endNorm = DateTime(end.year, end.month, end.day);

    while (!current.isAfter(endNorm)) {
      final logs = byDate[current];
      if (logs == null || logs.isEmpty) {
        result.add(null);
      } else {
        double calories = 0, carbs = 0, protein = 0, fat = 0, fiber = 0;
        double sugar = 0, saturatedFat = 0, sodium = 0, potassium = 0;
        double calcium = 0, iron = 0, vitaminC = 0;

        for (final log in logs) {
          calories += log.calories as double;
          carbs += log.carbohydrates as double;
          protein += log.protein as double;
          fat += log.fat as double;
          fiber += log.fiber as double;
          sugar += log.sugar as double;
          saturatedFat += log.saturatedFat as double;
          sodium += log.sodium as double;
          potassium += log.potassium as double;
          calcium += log.calcium as double;
          iron += log.iron as double;
          vitaminC += log.vitaminC as double;
        }

        result.add(NutritionReport(
          date: current,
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
        ));
      }
      current = current.add(const Duration(days: 1));
    }

    return result;
  }
}
