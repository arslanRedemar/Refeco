import 'package:drift/drift.dart' show Value;
import 'package:flutter/foundation.dart';

import '../../../../database/daos/consumption_log_dao.dart';
import '../../../../database/daos/meal_plan_dao.dart';
import '../../../../database/app_database.dart' as db;
import '../../domain/entities/consumption_log.dart';
import '../../domain/repositories/consumption_log_repository.dart';

const _tag = '[consumption-log/repo]';

/// Drift-backed implementation of [ConsumptionLogRepository].
///
/// Uses [ConsumptionLogDao] for log CRUD operations and [MealPlanDao] to
/// manage the [isConsumed] flag on linked meal plan entries.
class ConsumptionLogRepositoryImpl implements ConsumptionLogRepository {
  final ConsumptionLogDao _logDao;
  final MealPlanDao _mealPlanDao;

  ConsumptionLogRepositoryImpl(this._logDao, this._mealPlanDao);

  // ---------------------------------------------------------------------------
  // Read — reactive streams
  // ---------------------------------------------------------------------------

  @override
  Stream<List<ConsumptionLog>> watchByDate(DateTime date) {
    return _logDao
        .watchByDate(date)
        .map((rows) => rows.map(_mapRowToEntity).toList());
  }

  @override
  Stream<List<ConsumptionLog>> watchByDateRange(
      DateTime start, DateTime end) {
    return _logDao
        .watchByDateRange(start, end)
        .map((rows) => rows.map(_mapRowToEntity).toList());
  }

  // ---------------------------------------------------------------------------
  // Read — one-shot futures
  // ---------------------------------------------------------------------------

  @override
  Future<List<ConsumptionLog>> getByDateRange(
      DateTime start, DateTime end) async {
    final rows = await _logDao.getByDateRange(start, end);
    return rows.map(_mapRowToEntity).toList();
  }

  @override
  Future<ConsumptionLog?> getByMealPlanEntryId(
      String mealPlanEntryId) async {
    final row =
        await _logDao.getByMealPlanEntryId(mealPlanEntryId);
    return row == null ? null : _mapRowToEntity(row);
  }

  // ---------------------------------------------------------------------------
  // Write
  // ---------------------------------------------------------------------------

  @override
  Future<void> insert(ConsumptionLog log) async {
    try {
      await _logDao.insertLog(_mapEntityToCompanion(log));
      debugPrint('$_tag insert: id=${log.id} name="${log.recipeName}" '
          'date=${log.date.toIso8601String().substring(0, 10)} '
          'cal=${log.calories.toStringAsFixed(0)}');
    } catch (e) {
      debugPrint('$_tag ${e.runtimeType}: insert failed id=${log.id}: $e');
      rethrow;
    }
  }

  @override
  Future<void> update(ConsumptionLog log) async {
    try {
      final row = _mapEntityToRow(log);
      await _logDao.updateLog(row);
      debugPrint('$_tag update: id=${log.id} servings=${log.servings} '
          'cal=${log.calories.toStringAsFixed(0)}');
    } catch (e) {
      debugPrint('$_tag ${e.runtimeType}: update failed id=${log.id}: $e');
      rethrow;
    }
  }

  @override
  Future<void> delete(String id) async {
    try {
      // Look up the row before deletion to find any linked plan entry.
      final target = await _logDao.getById(id);

      await _logDao.deleteById(id);

      // Reset the linked meal plan entry's consumed flag if applicable.
      if (target?.mealPlanEntryId != null) {
        await _mealPlanDao.setConsumed(target!.mealPlanEntryId!, false);
        debugPrint(
            '$_tag delete: reset isConsumed for entryId=${target.mealPlanEntryId}');
      }

      debugPrint('$_tag delete: id=$id');
    } catch (e) {
      debugPrint('$_tag ${e.runtimeType}: delete failed id=$id: $e');
      rethrow;
    }
  }

  @override
  Future<void> setMealPlanEntryConsumed(
      String entryId, bool isConsumed) async {
    try {
      await _mealPlanDao.setConsumed(entryId, isConsumed);
      debugPrint(
          '$_tag setMealPlanEntryConsumed: entryId=$entryId isConsumed=$isConsumed');
    } catch (e) {
      debugPrint(
          '$_tag ${e.runtimeType}: setMealPlanEntryConsumed failed: $e');
      rethrow;
    }
  }

  @override
  Stream<bool> watchMealPlanEntryConsumed(String entryId) {
    return _mealPlanDao.watchIsConsumed(entryId);
  }

  // ---------------------------------------------------------------------------
  // Mapping helpers
  // ---------------------------------------------------------------------------

  ConsumptionLog _mapRowToEntity(db.ConsumptionLogsTableData row) {
    return ConsumptionLog(
      id: row.id,
      date: row.date,
      mealType: row.mealType,
      recipeId: row.recipeId,
      recipeName: row.recipeName,
      servings: row.servings,
      mealPlanEntryId: row.mealPlanEntryId,
      calories: row.calories,
      carbohydrates: row.carbohydrates,
      protein: row.protein,
      fat: row.fat,
      fiber: row.fiber,
      sugar: row.sugar,
      saturatedFat: row.saturatedFat,
      sodium: row.sodium,
      potassium: row.potassium,
      calcium: row.calcium,
      iron: row.iron,
      vitaminC: row.vitaminC,
      cholesterol: row.cholesterol,
      transFat: row.transFat,
      zinc: row.zinc,
      phosphorus: row.phosphorus,
      vitaminA: row.vitaminA,
      vitaminD: row.vitaminD,
      folate: row.folate,
      vitaminB12: row.vitaminB12,
      loggedAt: row.loggedAt,
    );
  }

  db.ConsumptionLogsTableCompanion _mapEntityToCompanion(
      ConsumptionLog log) {
    return db.ConsumptionLogsTableCompanion(
      id: Value(log.id),
      date: Value(log.date),
      mealType: Value(log.mealType),
      recipeId: Value(log.recipeId),
      recipeName: Value(log.recipeName),
      servings: Value(log.servings),
      mealPlanEntryId: Value(log.mealPlanEntryId),
      calories: Value(log.calories),
      carbohydrates: Value(log.carbohydrates),
      protein: Value(log.protein),
      fat: Value(log.fat),
      fiber: Value(log.fiber),
      sugar: Value(log.sugar),
      saturatedFat: Value(log.saturatedFat),
      sodium: Value(log.sodium),
      potassium: Value(log.potassium),
      calcium: Value(log.calcium),
      iron: Value(log.iron),
      vitaminC: Value(log.vitaminC),
      cholesterol: Value(log.cholesterol),
      transFat: Value(log.transFat),
      zinc: Value(log.zinc),
      phosphorus: Value(log.phosphorus),
      vitaminA: Value(log.vitaminA),
      vitaminD: Value(log.vitaminD),
      folate: Value(log.folate),
      vitaminB12: Value(log.vitaminB12),
      loggedAt: Value(log.loggedAt),
    );
  }

  db.ConsumptionLogsTableData _mapEntityToRow(ConsumptionLog log) {
    return db.ConsumptionLogsTableData(
      id: log.id,
      date: log.date,
      mealType: log.mealType,
      recipeId: log.recipeId,
      recipeName: log.recipeName,
      servings: log.servings,
      mealPlanEntryId: log.mealPlanEntryId,
      calories: log.calories,
      carbohydrates: log.carbohydrates,
      protein: log.protein,
      fat: log.fat,
      fiber: log.fiber,
      sugar: log.sugar,
      saturatedFat: log.saturatedFat,
      sodium: log.sodium,
      potassium: log.potassium,
      calcium: log.calcium,
      iron: log.iron,
      vitaminC: log.vitaminC,
      cholesterol: log.cholesterol,
      transFat: log.transFat,
      zinc: log.zinc,
      phosphorus: log.phosphorus,
      vitaminA: log.vitaminA,
      vitaminD: log.vitaminD,
      folate: log.folate,
      vitaminB12: log.vitaminB12,
      loggedAt: log.loggedAt,
    );
  }
}
