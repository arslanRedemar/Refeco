import 'package:drift/drift.dart';
import 'package:flutter/foundation.dart';
import 'package:uuid/uuid.dart';

import '../../../../database/app_database.dart' as db;
import '../../../../database/daos/fridge_leftover_dao.dart';
import '../../../../database/daos/meal_plan_dao.dart';
import '../../../../database/daos/recipe_dao.dart';
import '../../domain/entities/meal_plan.dart' as domain;

const _tag = '[ReFeco][MealPlan]';

class MealPlanRepositoryImpl {
  final MealPlanDao _dao;
  final FridgeLeftoverDao _leftoverDao;
  final RecipeDao _recipeDao;

  MealPlanRepositoryImpl(this._dao, this._leftoverDao, this._recipeDao);

  Stream<List<domain.MealPlan>> watchAll() {
    return _dao.watchAll().asyncMap((plans) async {
      return Future.wait(plans.map(_loadWithEntries));
    });
  }

  Future<List<domain.MealPlan>> getAll() async {
    final plans = await _dao.getAll();
    return Future.wait(plans.map(_loadWithEntries));
  }

  Future<domain.MealPlan?> getById(String id) async {
    final result = await _dao.getPlanWithEntries(id);
    if (result == null) return null;
    return await _mapWithEntries(result);
  }

  Future<String> savePlan(domain.MealPlan plan) async {
    try {
      await _dao.insertPlan(db.MealPlansTableCompanion(
        id: Value(plan.id),
        name: Value(plan.name),
        startDate: Value(plan.startDate),
        endDate: Value(plan.endDate),
        notes: Value(plan.notes),
        isActive: Value(plan.isActive),
      ));

      if (plan.entries.isNotEmpty) {
        await _dao.insertEntries(plan.entries.map((e) {
          return db.MealPlanEntriesTableCompanion(
            id: Value(e.id),
            mealPlanId: Value(plan.id),
            recipeId: Value(e.recipeId),
            date: Value(e.date),
            mealType: Value(e.mealType),
            servings: Value(e.servings),
            notes: Value(e.notes),
            dishRole: Value(e.dishRole),
            leftoverItemId: Value(e.leftoverItemId),
          );
        }).toList());
      }

      debugPrint('$_tag ✓ savePlan: id=${plan.id} name="${plan.name}" entries=${plan.entries.length}');
      return plan.id;
    } catch (e) {
      debugPrint('$_tag ✗ savePlan failed: id=${plan.id} $e');
      rethrow;
    }
  }

  Future<void> deletePlan(String id) async {
    try {
      await _dao.deleteEntriesByPlanId(id);
      await _dao.deletePlan(id);
      debugPrint('$_tag ✓ deletePlan: id=$id');
    } catch (e) {
      debugPrint('$_tag ✗ deletePlan failed: id=$id $e');
      rethrow;
    }
  }

  Future<void> renamePlan(String id, String name) async {
    try {
      final plan = await _dao.getById(id);
      if (plan == null) {
        debugPrint('$_tag ✗ renamePlan: plan not found id=$id');
        return;
      }
      await _dao.updatePlan(plan.copyWith(name: name));
      debugPrint('$_tag ✓ renamePlan: id=$id name="$name"');
    } catch (e) {
      debugPrint('$_tag ✗ renamePlan failed: id=$id $e');
      rethrow;
    }
  }

  Future<void> updateEntryServings(String entryId, double servings) async {
    try {
      await _dao.updateEntryServings(entryId, servings);
      debugPrint('$_tag ✓ updateEntryServings: entryId=$entryId servings=$servings');
    } catch (e) {
      debugPrint('$_tag ✗ updateEntryServings failed: entryId=$entryId $e');
      rethrow;
    }
  }

  /// Replaces the recipe on a single meal plan entry.
  ///
  /// [recipeName] and [recipeCalories] are accepted for logging only; the table
  /// stores only [recipeId] and resolves the rest via a join at read-time.
  Future<void> updateEntryRecipe(
    String entryId,
    String recipeId,
    String? recipeName,
    double? recipeCalories,
  ) async {
    try {
      await _dao.updateEntryRecipe(entryId, recipeId);
      debugPrint(
          '$_tag updateEntryRecipe: entryId=$entryId recipeId=$recipeId name=$recipeName cal=$recipeCalories');
    } catch (e) {
      debugPrint('$_tag ✗ updateEntryRecipe failed: entryId=$entryId $e');
      rethrow;
    }
  }

  /// Inserts a new meal plan entry for the given plan and date.
  ///
  /// [recipeName] and [recipeCalories] are not stored in the entry row
  /// (resolved at read-time via a join), but are logged for traceability.
  Future<void> addEntry({
    required String planId,
    required DateTime date,
    required String mealType,
    required String recipeId,
    String? recipeName,
    double? recipeCalories,
    double servings = 1.0,
    String? dishRole,
    String? leftoverItemId,
  }) async {
    try {
      final entryId = const Uuid().v4();
      await _dao.insertEntry(db.MealPlanEntriesTableCompanion(
        id: Value(entryId),
        mealPlanId: Value(planId),
        recipeId: Value(recipeId),
        date: Value(date),
        mealType: Value(mealType),
        servings: Value(servings),
        dishRole: Value(dishRole),
        leftoverItemId: Value(leftoverItemId),
      ));
      debugPrint(
          '$_tag ✓ addEntry: entryId=$entryId planId=$planId date=$date mealType=$mealType recipeId=$recipeId name=$recipeName cal=$recipeCalories');
    } catch (e) {
      debugPrint('$_tag ✗ addEntry failed: planId=$planId recipeId=$recipeId $e');
      rethrow;
    }
  }

  /// Deletes a single meal plan entry identified by [entryId].
  Future<void> deleteEntry(String entryId) async {
    try {
      await _dao.deleteEntry(entryId);
      debugPrint('$_tag ✓ deleteEntry: entryId=$entryId');
    } catch (e) {
      debugPrint('$_tag ✗ deleteEntry failed: entryId=$entryId $e');
      rethrow;
    }
  }

  Future<void> toggleActive(String id, bool isActive) async {
    try {
      final plan = await _dao.getById(id);
      if (plan == null) {
        debugPrint('$_tag ✗ toggleActive: plan not found id=$id');
        return;
      }
      await _dao.updatePlan(plan.copyWith(isActive: isActive));
      debugPrint('$_tag ✓ toggleActive: id=$id isActive=$isActive');
    } catch (e) {
      debugPrint('$_tag ✗ toggleActive failed: id=$id $e');
      rethrow;
    }
  }

  Future<domain.MealPlan> _loadWithEntries(db.MealPlansTableData plan) async {
    final result = await _dao.getPlanWithEntries(plan.id);
    if (result == null) {
      return domain.MealPlan(
        id: plan.id,
        name: plan.name,
        startDate: plan.startDate,
        endDate: plan.endDate,
        notes: plan.notes,
        isActive: plan.isActive,
        createdAt: plan.createdAt,
      );
    }
    return await _mapWithEntries(result);
  }

  Future<domain.MealPlan> _mapWithEntries(MealPlanWithEntries result) async {
    // 남은음식 ID 일괄 조회
    final leftoverIds = result.entries
        .where((e) => e.entry.leftoverItemId != null)
        .map((e) => e.entry.leftoverItemId!)
        .toSet();

    final leftoverMap = <String, db.FridgeLeftoversTableData>{};
    for (final id in leftoverIds) {
      final lo = await _leftoverDao.getById(id);
      if (lo != null) leftoverMap[id] = lo;
    }

    final entries = await Future.wait(result.entries.map((e) async {
      final loId = e.entry.leftoverItemId;
      if (loId != null) {
        // 남은음식 entry
        final lo = leftoverMap[loId];
        final linkedRecipeId = lo?.linkedRecipeId;

        // 칼로리: manualCalories 우선, 없으면 linkedRecipeId로 레시피 조회
        double? calories = lo?.manualCalories;
        if (calories == null && linkedRecipeId != null) {
          final nutrition =
              await _recipeDao.getNutritionByRecipeId(linkedRecipeId);
          calories = nutrition?.calories;
        }

        return domain.MealPlanEntry(
          id: e.entry.id,
          mealPlanId: e.entry.mealPlanId,
          // 링크된 레시피가 있으면 실제 recipeId 사용 (탭 네비게이션용)
          recipeId: linkedRecipeId ?? e.entry.recipeId,
          date: e.entry.date,
          mealType: e.entry.mealType,
          servings: e.entry.servings,
          notes: e.entry.notes,
          recipeName: lo?.name,
          recipeCalories: calories,
          dishRole: e.entry.dishRole,
          leftoverItemId: loId,
        );
      }
      // 일반 레시피 entry
      return domain.MealPlanEntry(
        id: e.entry.id,
        mealPlanId: e.entry.mealPlanId,
        recipeId: e.entry.recipeId,
        date: e.entry.date,
        mealType: e.entry.mealType,
        servings: e.entry.servings,
        notes: e.entry.notes,
        recipeName: e.recipe?.name,
        dishRole: e.entry.dishRole,
        leftoverItemId: null,
      );
    }));

    return domain.MealPlan(
      id: result.plan.id,
      name: result.plan.name,
      startDate: result.plan.startDate,
      endDate: result.plan.endDate,
      notes: result.plan.notes,
      isActive: result.plan.isActive,
      createdAt: result.plan.createdAt,
      entries: entries,
    );
  }
}
