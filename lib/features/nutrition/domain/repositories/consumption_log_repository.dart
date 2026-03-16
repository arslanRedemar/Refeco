import '../entities/consumption_log.dart';

/// Abstract interface for consumption log persistence.
///
/// The data layer provides [ConsumptionLogRepositoryImpl] which uses
/// [ConsumptionLogDao] and [MealPlanDao] as its data sources.
abstract class ConsumptionLogRepository {
  /// Streams all consumption logs for the given [date] (day boundary).
  Stream<List<ConsumptionLog>> watchByDate(DateTime date);

  /// Streams all consumption logs between [start] and [end] (inclusive).
  Stream<List<ConsumptionLog>> watchByDateRange(DateTime start, DateTime end);

  /// Returns all consumption logs between [start] and [end] once (non-reactive).
  Future<List<ConsumptionLog>> getByDateRange(DateTime start, DateTime end);

  /// Inserts a new consumption log.
  Future<void> insert(ConsumptionLog log);

  /// Replaces an existing consumption log (matched by [ConsumptionLog.id]).
  Future<void> update(ConsumptionLog log);

  /// Deletes the consumption log identified by [id].
  ///
  /// If the log is linked to a meal plan entry via [ConsumptionLog.mealPlanEntryId],
  /// the implementation must also reset that entry's [isConsumed] flag to false.
  Future<void> delete(String id);

  /// Returns the consumption log linked to [mealPlanEntryId], or null.
  Future<ConsumptionLog?> getByMealPlanEntryId(String mealPlanEntryId);

  /// Sets the [isConsumed] flag on a meal plan entry.
  Future<void> setMealPlanEntryConsumed(String entryId, bool isConsumed);

  /// Streams the [isConsumed] flag of a single meal plan entry.
  Stream<bool> watchMealPlanEntryConsumed(String entryId);
}
