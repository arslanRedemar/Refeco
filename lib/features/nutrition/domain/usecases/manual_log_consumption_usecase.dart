import 'package:uuid/uuid.dart';

import '../../../recipe/domain/entities/nutrition_info.dart';
import '../entities/consumption_log.dart';
import '../repositories/consumption_log_repository.dart';

/// Parameters required for a manual consumption log entry.
class ManualLogParams {
  final DateTime date;
  final String mealType;
  final String recipeName;
  final double servings;

  /// Optional source recipe ID (null when no recipe was selected).
  final String? recipeId;

  /// Optional nutrition info from a selected recipe or manual input.
  final NutritionInfo? nutritionInfo;

  /// Directly supplied calorie value when no [NutritionInfo] is available.
  final double? manualCalories;

  const ManualLogParams({
    required this.date,
    required this.mealType,
    required this.recipeName,
    required this.servings,
    this.recipeId,
    this.nutritionInfo,
    this.manualCalories,
  });
}

/// Creates a [ConsumptionLog] from manually supplied data.
///
/// If [ManualLogParams.nutritionInfo] is provided the snapshot is calculated as
/// (per-serving values) × servings.  If only [ManualLogParams.manualCalories]
/// is given, all other nutrition fields are 0. If neither is set all fields
/// default to 0.
class ManualLogConsumptionUseCase {
  final ConsumptionLogRepository _repository;

  ManualLogConsumptionUseCase(this._repository);

  Future<ConsumptionLog> execute(ManualLogParams params) async {
    final s = params.servings;
    final n = params.nutritionInfo;

    // If only a manual calorie value was given, use it; otherwise use recipe info.
    final double calories;
    if (n != null) {
      calories = n.calories * s;
    } else if (params.manualCalories != null) {
      calories = params.manualCalories! * s;
    } else {
      calories = 0.0;
    }

    final log = ConsumptionLog(
      id: const Uuid().v4(),
      date: DateTime(params.date.year, params.date.month, params.date.day),
      mealType: params.mealType,
      recipeId: params.recipeId,
      recipeName: params.recipeName,
      servings: s,
      calories: calories,
      carbohydrates: (n?.carbohydrates ?? 0.0) * s,
      protein: (n?.protein ?? 0.0) * s,
      fat: (n?.fat ?? 0.0) * s,
      fiber: (n?.fiber ?? 0.0) * s,
      sugar: (n?.sugar ?? 0.0) * s,
      saturatedFat: (n?.saturatedFat ?? 0.0) * s,
      sodium: (n?.sodium ?? 0.0) * s,
      potassium: (n?.potassium ?? 0.0) * s,
      calcium: (n?.calcium ?? 0.0) * s,
      iron: (n?.iron ?? 0.0) * s,
      vitaminC: (n?.vitaminC ?? 0.0) * s,
      loggedAt: DateTime.now(),
    );

    await _repository.insert(log);
    return log;
  }
}
