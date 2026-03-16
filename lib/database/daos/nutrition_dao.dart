import 'package:drift/drift.dart';

import '../app_database.dart';
import '../tables/nutrition_info_table.dart';

part 'nutrition_dao.g.dart';

@DriftAccessor(tables: [NutritionInfoTable])
class NutritionDao extends DatabaseAccessor<AppDatabase>
    with _$NutritionDaoMixin {
  NutritionDao(super.db);

  Future<NutritionInfoTableData?> getByRecipeId(String recipeId) =>
      (select(nutritionInfoTable)
            ..where((t) => t.recipeId.equals(recipeId)))
          .getSingleOrNull();

  Future<List<NutritionInfoTableData>> getAll() =>
      select(nutritionInfoTable).get();

  Future<int> insertNutrition(NutritionInfoTableCompanion companion) =>
      into(nutritionInfoTable).insert(companion);

  Future<bool> updateNutrition(NutritionInfoTableData info) =>
      (update(nutritionInfoTable)..where((t) => t.id.equals(info.id)))
          .write(NutritionInfoTableCompanion(
            calories: Value(info.calories),
            carbohydrates: Value(info.carbohydrates),
            protein: Value(info.protein),
            fat: Value(info.fat),
          ))
          .then((n) => n > 0);

  Future<int> deleteByRecipeId(String recipeId) =>
      (delete(nutritionInfoTable)
            ..where((t) => t.recipeId.equals(recipeId)))
          .go();

  Future<void> insertAll(List<NutritionInfoTableCompanion> companions) async {
    await batch((batch) {
      batch.insertAll(nutritionInfoTable, companions,
          mode: InsertMode.insertOrIgnore);
    });
  }
}
