import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../../core/providers/core_providers.dart';
import '../../../recipe/presentation/providers/recipe_providers.dart';
import '../../data/repositories/consumption_log_repository_impl.dart';
import '../../domain/entities/consumption_log.dart';
import '../../domain/entities/nutrition_report.dart';
import '../../domain/repositories/consumption_log_repository.dart';
import '../../domain/usecases/delete_consumption_log_usecase.dart';
import '../../domain/usecases/get_consumption_calendar_usecase.dart';
import '../../domain/usecases/get_consumption_history_usecase.dart';
import '../../domain/usecases/get_consumption_nutrition_by_date_usecase.dart';
import '../../domain/usecases/log_consumption_from_plan_usecase.dart';
import '../../domain/usecases/manual_log_consumption_usecase.dart';
import '../../domain/usecases/toggle_plan_entry_consumed_usecase.dart';
import '../../domain/usecases/update_consumption_log_usecase.dart';
import '../../../meal_plan/domain/entities/meal_plan.dart';

part 'consumption_log_providers.g.dart';

// ---------------------------------------------------------------------------
// Report mode enum
// ---------------------------------------------------------------------------

/// Toggles the nutrition report screen between plan-based and
/// consumption-log-based views.
enum NutritionReportMode { plan, consumption }

// ---------------------------------------------------------------------------
// Repository DI
// ---------------------------------------------------------------------------

/// Provides the [ConsumptionLogRepository] backed by Drift DAOs.
@riverpod
ConsumptionLogRepository consumptionLogRepository(
    ConsumptionLogRepositoryRef ref) {
  final db = ref.watch(appDatabaseProvider);
  return ConsumptionLogRepositoryImpl(
    db.consumptionLogDao,
    db.mealPlanDao,
  );
}

// ---------------------------------------------------------------------------
// Mode provider
// ---------------------------------------------------------------------------

/// Holds the current [NutritionReportMode] selection.
///
/// Defaults to [NutritionReportMode.plan] so the existing plan view is shown
/// on first launch.
@riverpod
class NutritionReportModeNotifier extends _$NutritionReportModeNotifier {
  @override
  NutritionReportMode build() => NutritionReportMode.plan;

  void setMode(NutritionReportMode mode) => state = mode;
}

// ---------------------------------------------------------------------------
// Reactive streams
// ---------------------------------------------------------------------------

/// Streams the list of [ConsumptionLog] entries for [date].
@riverpod
Stream<List<ConsumptionLog>> consumptionLogByDate(
    ConsumptionLogByDateRef ref, DateTime date) {
  final repo = ref.watch(consumptionLogRepositoryProvider);
  return repo.watchByDate(date);
}

/// Streams whether a specific meal plan entry has been marked as consumed.
@riverpod
Stream<bool> isMealPlanEntryConsumed(
    IsMealPlanEntryConsumedRef ref, String entryId) {
  final repo = ref.watch(consumptionLogRepositoryProvider);
  return repo.watchMealPlanEntryConsumed(entryId);
}

// ---------------------------------------------------------------------------
// Nutrition aggregation providers
// ---------------------------------------------------------------------------

/// Computes a [NutritionReport] by summing all consumption logs for [date].
///
/// Returns null if there are no logs for that day.
@riverpod
Future<NutritionReport?> consumptionNutritionByDate(
  ConsumptionNutritionByDateRef ref,
  DateTime date,
) async {
  final repo = ref.watch(consumptionLogRepositoryProvider);
  final useCase = GetConsumptionNutritionByDateUseCase(repo);
  return useCase.execute(date);
}

/// Returns [NutritionReport?] for each of the last [days] days (oldest first).
///
/// Null entries indicate days with no consumption logs.
@riverpod
Future<List<NutritionReport?>> consumptionHistory(
    ConsumptionHistoryRef ref, int days) async {
  final repo = ref.watch(consumptionLogRepositoryProvider);
  final useCase = GetConsumptionHistoryUseCase(repo);
  final today = DateTime.now();
  final end = DateTime(today.year, today.month, today.day);
  final start = end.subtract(Duration(days: days - 1));
  return useCase.execute(start, end);
}

/// Returns consumption [NutritionReport?] for each day of the current
/// calendar week (Mon–Sun, oldest first, 7 entries).
@riverpod
Future<List<NutritionReport?>> consumptionWeeklyNutrition(
    ConsumptionWeeklyNutritionRef ref) async {
  return ref.watch(consumptionHistoryProvider(7).future);
}

/// Returns consumption [NutritionReport?] for each day of the current month
/// (1st through today, oldest first).
@riverpod
Future<List<NutritionReport?>> consumptionMonthlyNutrition(
    ConsumptionMonthlyNutritionRef ref) async {
  return ref.watch(consumptionHistoryProvider(30).future);
}

/// Maps each day in [year]/[month] to its total calorie intake.
///
/// Days without logs are omitted; callers should treat missing keys as 0.
@riverpod
Future<Map<DateTime, double>> consumptionCalendar(
  ConsumptionCalendarRef ref,
  int year,
  int month,
) async {
  final repo = ref.watch(consumptionLogRepositoryProvider);
  final useCase = GetConsumptionCalendarUseCase(repo);
  return useCase.execute(year, month);
}

// ---------------------------------------------------------------------------
// CRUD Notifier
// ---------------------------------------------------------------------------

/// Handles all write operations for consumption logs.
///
/// After each mutation the relevant providers are invalidated so the UI
/// rebuilds automatically.
@riverpod
class ConsumptionLogNotifier extends _$ConsumptionLogNotifier {
  @override
  void build() {}

  ConsumptionLogRepository get _repo =>
      ref.read(consumptionLogRepositoryProvider);

  /// Creates a log from a meal plan entry and marks the entry as consumed.
  Future<ConsumptionLog> logFromPlan(MealPlanEntry entry) async {
    final repo = _repo;
    final recipe = await ref.read(recipeByIdProvider(entry.recipeId).future);
    final useCase = LogConsumptionFromPlanUseCase(repo);
    final log = await useCase.execute(
      entry: entry,
      nutritionInfo: recipe?.nutritionInfo,
    );
    _invalidateForDate(log.date);
    ref.invalidate(
        isMealPlanEntryConsumedProvider(entry.id));
    _log('[consumption-log/logFromPlan] Log #${log.id} created '
        'for plan entry ${entry.id} (${entry.recipeName})');
    return log;
  }

  /// Creates a manual consumption log from user-supplied parameters.
  Future<ConsumptionLog> manualLog(ManualLogParams params) async {
    final repo = _repo;
    final useCase = ManualLogConsumptionUseCase(repo);
    final log = await useCase.execute(params);
    _invalidateForDate(log.date);
    _log('[consumption-log/manualLog] Log #${log.id} created: '
        '"${log.recipeName}" ${log.calories.toStringAsFixed(0)} kcal');
    return log;
  }

  /// Toggles the [isConsumed] state for a meal plan entry.
  ///
  /// If toggling to consumed, a log is created; if toggling off, the linked
  /// log is deleted.
  Future<void> togglePlanEntryConsumed(
      MealPlanEntry entry, bool currentState) async {
    final repo = _repo;
    final recipe = await ref.read(recipeByIdProvider(entry.recipeId).future);
    final logFromPlanUseCase = LogConsumptionFromPlanUseCase(repo);
    final toggleUseCase =
        TogglePlanEntryConsumedUseCase(repo, logFromPlanUseCase);
    await toggleUseCase.execute(
      entry: entry,
      currentState: currentState,
      nutritionInfo: recipe?.nutritionInfo,
    );
    final date = DateTime(entry.date.year, entry.date.month, entry.date.day);
    _invalidateForDate(date);
    ref.invalidate(isMealPlanEntryConsumedProvider(entry.id));
    _log(
        '[consumption-log/toggleConsumed] entry ${entry.id} '
        'isConsumed=${!currentState}');
  }

  /// Updates [log] with a new [newServings] count (nutrition recalculated).
  Future<void> updateServings(ConsumptionLog log, double newServings) async {
    final repo = _repo;
    final useCase = UpdateConsumptionLogUseCase(repo);
    await useCase.execute(log, newServings);
    _invalidateForDate(log.date);
    _log('[consumption-log/updateServings] Log #${log.id} '
        'servings $newServings');
  }

  /// Deletes a consumption log and resets any linked plan entry flag.
  Future<void> deleteLog(ConsumptionLog log) async {
    final repo = _repo;
    final useCase = DeleteConsumptionLogUseCase(repo);
    await useCase.execute(log.id);
    _invalidateForDate(log.date);
    if (log.mealPlanEntryId != null) {
      ref.invalidate(
          isMealPlanEntryConsumedProvider(log.mealPlanEntryId!));
    }
    _log('[consumption-log/deleteLog] Log #${log.id} deleted');
  }

  /// Invalidates all date-sensitive providers for [date].
  void _invalidateForDate(DateTime date) {
    ref.invalidate(consumptionLogByDateProvider(date));
    ref.invalidate(consumptionNutritionByDateProvider(date));
    ref.invalidate(consumptionWeeklyNutritionProvider);
    ref.invalidate(consumptionMonthlyNutritionProvider);
    ref.invalidate(
        consumptionCalendarProvider(date.year, date.month));
    ref.invalidate(consumptionHistoryProvider(7));
    ref.invalidate(consumptionHistoryProvider(30));
  }
}

/// Thin wrapper around [print] that follows the [feature/action] log prefix
/// convention used throughout the codebase.
void _log(String message) {
  // ignore: avoid_print
  print(message);
}
