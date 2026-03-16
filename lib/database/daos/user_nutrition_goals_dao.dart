import 'package:drift/drift.dart';

import '../app_database.dart';
import '../tables/user_nutrition_goals_table.dart';

part 'user_nutrition_goals_dao.g.dart';

/// Data Access Object for the [UserNutritionGoalsTable].
///
/// Provides reactive streaming, upsert, and delete operations for
/// user-defined nutrition goal overrides.
@DriftAccessor(tables: [UserNutritionGoalsTable])
class UserNutritionGoalsDao extends DatabaseAccessor<AppDatabase>
    with _$UserNutritionGoalsDaoMixin {
  UserNutritionGoalsDao(super.db);

  /// Returns a reactive stream of all user nutrition goal rows.
  Stream<List<UserNutritionGoalsTableData>> getAllGoals() =>
      select(userNutritionGoalsTable).watch();

  /// Returns a one-shot snapshot of all user nutrition goal rows.
  Future<List<UserNutritionGoalsTableData>> getAllGoalsOnce() =>
      select(userNutritionGoalsTable).get();

  /// Inserts or updates a goal for [nutrientKey] with [value].
  ///
  /// If a row already exists for the key it is replaced, otherwise a new row is
  /// inserted. The goal is always set to enabled on upsert.
  Future<void> upsertGoal(String nutrientKey, double value) async {
    await into(userNutritionGoalsTable).insertOnConflictUpdate(
      UserNutritionGoalsTableCompanion.insert(
        nutrientKey: nutrientKey,
        customGoalValue: value,
        isEnabled: const Value(true),
        updatedAt: DateTime.now(),
      ),
    );
  }

  /// Removes the custom goal for [nutrientKey], reverting to automatic calculation.
  Future<int> deleteGoal(String nutrientKey) =>
      (delete(userNutritionGoalsTable)
            ..where((t) => t.nutrientKey.equals(nutrientKey)))
          .go();

  /// Removes all custom goals, reverting every nutrient to automatic calculation.
  Future<int> deleteAllGoals() => delete(userNutritionGoalsTable).go();
}
