import 'package:drift/drift.dart';

import '../app_database.dart';
import '../tables/meal_plans_table.dart';
import '../tables/meal_plan_entries_table.dart';
import '../tables/recipes_table.dart';

part 'meal_plan_dao.g.dart';

class MealPlanEntryWithRecipe {
  final MealPlanEntriesTableData entry;

  /// 레시피 엔트리인 경우 non-null. 남은음식 엔트리인 경우 null.
  final RecipesTableData? recipe;

  MealPlanEntryWithRecipe({required this.entry, required this.recipe});
}

class MealPlanWithEntries {
  final MealPlansTableData plan;
  final List<MealPlanEntryWithRecipe> entries;

  MealPlanWithEntries({required this.plan, required this.entries});
}

@DriftAccessor(tables: [MealPlansTable, MealPlanEntriesTable, RecipesTable])
class MealPlanDao extends DatabaseAccessor<AppDatabase>
    with _$MealPlanDaoMixin {
  MealPlanDao(super.db);

  Stream<List<MealPlansTableData>> watchAll() =>
      (select(mealPlansTable)
            ..orderBy([(t) => OrderingTerm.desc(t.createdAt)]))
          .watch();

  Future<List<MealPlansTableData>> getAll() =>
      (select(mealPlansTable)
            ..orderBy([(t) => OrderingTerm.desc(t.createdAt)]))
          .get();

  Future<MealPlansTableData?> getById(String id) =>
      (select(mealPlansTable)..where((t) => t.id.equals(id)))
          .getSingleOrNull();

  Future<MealPlansTableData?> getActivePlan() =>
      (select(mealPlansTable)..where((t) => t.isActive.equals(true)))
          .getSingleOrNull();

  Future<List<MealPlanEntriesTableData>> getEntriesByPlanId(String planId) =>
      (select(mealPlanEntriesTable)
            ..where((t) => t.mealPlanId.equals(planId))
            ..orderBy([(t) => OrderingTerm.asc(t.date)]))
          .get();

  Future<MealPlanWithEntries?> getPlanWithEntries(String planId) async {
    final plan = await getById(planId);
    if (plan == null) return null;

    final entries = await getEntriesByPlanId(planId);

    // 남은음식 엔트리는 recipeId를 sentinel로 사용하므로 레시피 조회에서 제외
    final recipeIds = entries
        .where((e) => e.leftoverItemId == null)
        .map((e) => e.recipeId)
        .toList();

    final recipes = recipeIds.isEmpty
        ? <RecipesTableData>[]
        : await (select(recipesTable)
              ..where((t) => t.id.isIn(recipeIds)))
            .get();

    final recipeMap = {for (final r in recipes) r.id: r};

    final entriesWithRecipes = entries.map((e) {
      if (e.leftoverItemId != null) {
        // 남은음식 엔트리: recipe = null
        return MealPlanEntryWithRecipe(entry: e, recipe: null);
      }
      final recipe = recipeMap[e.recipeId];
      if (recipe == null) return null; // 레시피 없으면 제외
      return MealPlanEntryWithRecipe(entry: e, recipe: recipe);
    }).whereType<MealPlanEntryWithRecipe>().toList();

    return MealPlanWithEntries(plan: plan, entries: entriesWithRecipes);
  }

  Future<int> insertPlan(MealPlansTableCompanion companion) =>
      into(mealPlansTable).insert(companion);

  Future<bool> updatePlan(MealPlansTableData plan) =>
      (update(mealPlansTable)..where((t) => t.id.equals(plan.id)))
          .write(MealPlansTableCompanion(
            name: Value(plan.name),
            isActive: Value(plan.isActive),
          ))
          .then((n) => n > 0);

  Future<int> deletePlan(String id) =>
      (delete(mealPlansTable)..where((t) => t.id.equals(id))).go();

  Future<int> insertEntry(MealPlanEntriesTableCompanion companion) =>
      into(mealPlanEntriesTable).insert(companion);

  Future<int> deleteEntriesByPlanId(String planId) =>
      (delete(mealPlanEntriesTable)
            ..where((t) => t.mealPlanId.equals(planId)))
          .go();

  Future<void> insertEntries(
      List<MealPlanEntriesTableCompanion> companions) async {
    await batch((batch) {
      batch.insertAll(mealPlanEntriesTable, companions);
    });
  }

  /// Updates the servings count for a single meal plan entry.
  Future<bool> updateEntryServings(String entryId, double servings) =>
      (update(mealPlanEntriesTable)..where((t) => t.id.equals(entryId)))
          .write(MealPlanEntriesTableCompanion(servings: Value(servings)))
          .then((n) => n > 0);

  /// Updates the recipe for a single meal plan entry.
  /// Only [recipeId] is stored in the table; [recipeName] and [recipeCalories]
  /// are resolved at read-time via a join and are accepted here for logging
  /// purposes but are not persisted as separate columns.
  Future<bool> updateEntryRecipe(String entryId, String recipeId) =>
      (update(mealPlanEntriesTable)..where((t) => t.id.equals(entryId)))
          .write(MealPlanEntriesTableCompanion(recipeId: Value(recipeId)))
          .then((n) => n > 0);

  /// Deletes a single meal plan entry by its [entryId].
  Future<int> deleteEntry(String entryId) =>
      (delete(mealPlanEntriesTable)..where((t) => t.id.equals(entryId))).go();

  /// Sets the [isConsumed] flag for a single meal plan entry.
  Future<bool> setConsumed(String entryId, bool isConsumed) =>
      (update(mealPlanEntriesTable)..where((t) => t.id.equals(entryId)))
          .write(MealPlanEntriesTableCompanion(
            isConsumed: Value(isConsumed),
          ))
          .then((n) => n > 0);

  /// Streams the [isConsumed] flag for a single meal plan entry.
  Stream<bool> watchIsConsumed(String entryId) =>
      (select(mealPlanEntriesTable)..where((t) => t.id.equals(entryId)))
          .watchSingleOrNull()
          .map((row) => row?.isConsumed ?? false);
}
