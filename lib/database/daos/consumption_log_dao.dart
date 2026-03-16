import 'package:drift/drift.dart';

import '../app_database.dart';
import '../tables/consumption_logs_table.dart';

part 'consumption_log_dao.g.dart';

@DriftAccessor(tables: [ConsumptionLogsTable])
class ConsumptionLogDao extends DatabaseAccessor<AppDatabase>
    with _$ConsumptionLogDaoMixin {
  ConsumptionLogDao(super.db);

  /// Streams all consumption logs for a specific day.
  ///
  /// [date] is compared by year/month/day (ignoring time component) by
  /// querying between midnight and 23:59:59.999 of that day.
  Stream<List<ConsumptionLogsTableData>> watchByDate(DateTime date) {
    final startOfDay = DateTime(date.year, date.month, date.day);
    final endOfDay = DateTime(date.year, date.month, date.day, 23, 59, 59, 999);
    return (select(consumptionLogsTable)
          ..where((t) => t.date.isBetweenValues(startOfDay, endOfDay))
          ..orderBy([(t) => OrderingTerm.asc(t.loggedAt)]))
        .watch();
  }

  /// Streams all consumption logs between [start] and [end] (inclusive).
  Stream<List<ConsumptionLogsTableData>> watchByDateRange(
      DateTime start, DateTime end) {
    final startOfDay = DateTime(start.year, start.month, start.day);
    final endOfDay = DateTime(end.year, end.month, end.day, 23, 59, 59, 999);
    return (select(consumptionLogsTable)
          ..where((t) => t.date.isBetweenValues(startOfDay, endOfDay))
          ..orderBy([(t) => OrderingTerm.asc(t.date),
              (t) => OrderingTerm.asc(t.loggedAt)]))
        .watch();
  }

  /// Returns all consumption logs between [start] and [end] (inclusive), once.
  Future<List<ConsumptionLogsTableData>> getByDateRange(
      DateTime start, DateTime end) {
    final startOfDay = DateTime(start.year, start.month, start.day);
    final endOfDay = DateTime(end.year, end.month, end.day, 23, 59, 59, 999);
    return (select(consumptionLogsTable)
          ..where((t) => t.date.isBetweenValues(startOfDay, endOfDay))
          ..orderBy([(t) => OrderingTerm.asc(t.date),
              (t) => OrderingTerm.asc(t.loggedAt)]))
        .get();
  }

  /// Inserts a new consumption log row and returns the number of affected rows.
  Future<int> insertLog(ConsumptionLogsTableCompanion companion) =>
      into(consumptionLogsTable).insert(companion);

  /// Updates an existing consumption log row. Returns true if a row was updated.
  Future<bool> updateLog(ConsumptionLogsTableData data) =>
      (update(consumptionLogsTable)..where((t) => t.id.equals(data.id)))
          .write(ConsumptionLogsTableCompanion(
            date: Value(data.date),
            mealType: Value(data.mealType),
            recipeId: Value(data.recipeId),
            recipeName: Value(data.recipeName),
            servings: Value(data.servings),
            mealPlanEntryId: Value(data.mealPlanEntryId),
            calories: Value(data.calories),
            carbohydrates: Value(data.carbohydrates),
            protein: Value(data.protein),
            fat: Value(data.fat),
            fiber: Value(data.fiber),
            sugar: Value(data.sugar),
            saturatedFat: Value(data.saturatedFat),
            sodium: Value(data.sodium),
            potassium: Value(data.potassium),
            calcium: Value(data.calcium),
            iron: Value(data.iron),
            vitaminC: Value(data.vitaminC),
          ))
          .then((n) => n > 0);

  /// Deletes the consumption log with the given [id].
  /// Returns the number of deleted rows (0 or 1).
  Future<int> deleteById(String id) =>
      (delete(consumptionLogsTable)..where((t) => t.id.equals(id))).go();

  /// Returns a single consumption log by its [id], or null if not found.
  Future<ConsumptionLogsTableData?> getById(String id) =>
      (select(consumptionLogsTable)..where((t) => t.id.equals(id)))
          .getSingleOrNull();

  /// Returns the consumption log linked to a specific meal plan entry, or null.
  Future<ConsumptionLogsTableData?> getByMealPlanEntryId(
      String entryId) =>
      (select(consumptionLogsTable)
            ..where((t) => t.mealPlanEntryId.equals(entryId)))
          .getSingleOrNull();
}
