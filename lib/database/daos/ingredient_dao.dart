import 'package:drift/drift.dart';

import '../app_database.dart';
import '../tables/ingredients_table.dart';

part 'ingredient_dao.g.dart';

@DriftAccessor(tables: [IngredientsTable])
class IngredientDao extends DatabaseAccessor<AppDatabase>
    with _$IngredientDaoMixin {
  IngredientDao(super.db);

  Stream<List<IngredientsTableData>> watchAll() =>
      select(ingredientsTable).watch();

  Future<List<IngredientsTableData>> getAll() =>
      select(ingredientsTable).get();

  Future<IngredientsTableData?> getById(String id) =>
      (select(ingredientsTable)..where((t) => t.id.equals(id)))
          .getSingleOrNull();

  Future<List<IngredientsTableData>> searchByName(String query) =>
      (select(ingredientsTable)
            ..where((t) => t.name.like('%$query%')))
          .get();

  /// 검색어·카테고리 필터 + LIMIT/OFFSET 을 적용해 재료 한 페이지를 반환한다.
  Future<List<IngredientsTableData>> getPageFiltered({
    required int limit,
    required int offset,
    String searchQuery = '',
    String category = 'all',
  }) {
    final query = select(ingredientsTable);
    if (searchQuery.isNotEmpty) {
      query.where((t) => t.name.like('%$searchQuery%'));
    }
    if (category != 'all') {
      query.where((t) => t.category.equals(category));
    }
    query.orderBy([(t) => OrderingTerm(expression: t.name)]);
    query.limit(limit, offset: offset);
    return query.get();
  }

  Future<List<IngredientsTableData>> getByCategory(String category) =>
      (select(ingredientsTable)
            ..where((t) => t.category.equals(category)))
          .get();

  Future<int> insertIngredient(IngredientsTableCompanion companion) =>
      into(ingredientsTable).insert(companion);

  Future<bool> updateIngredient(IngredientsTableData ingredient) =>
      (update(ingredientsTable)..where((t) => t.id.equals(ingredient.id)))
          .write(IngredientsTableCompanion(
            name: Value(ingredient.name),
            category: Value(ingredient.category),
            unit: Value(ingredient.unit),
            caloriesPer100g: Value(ingredient.caloriesPer100g),
            carbohydratesPer100g: Value(ingredient.carbohydratesPer100g),
            proteinPer100g: Value(ingredient.proteinPer100g),
            fatPer100g: Value(ingredient.fatPer100g),
            fiberPer100g: Value(ingredient.fiberPer100g),
            sodiumPer100g: Value(ingredient.sodiumPer100g),
            sugarPer100g: Value(ingredient.sugarPer100g),
            saturatedFatPer100g: Value(ingredient.saturatedFatPer100g),
            calciumPer100g: Value(ingredient.calciumPer100g),
            ironPer100g: Value(ingredient.ironPer100g),
            potassiumPer100g: Value(ingredient.potassiumPer100g),
            vitaminCPer100g: Value(ingredient.vitaminCPer100g),
          ))
          .then((n) => n > 0);

  Future<int> deleteById(String id) =>
      (delete(ingredientsTable)..where((t) => t.id.equals(id))).go();

  Future<void> insertAll(List<IngredientsTableCompanion> companions) async {
    await batch((batch) {
      batch.insertAll(ingredientsTable, companions,
          mode: InsertMode.insertOrIgnore);
    });
  }

  /// JSON 시드 최신화용: 기존 레코드는 영양소·gramsPerUnit을 덮어쓰고
  /// 없는 레코드는 새로 삽입한다.
  Future<void> upsertAll(List<IngredientsTableCompanion> companions) async {
    await batch((batch) {
      batch.insertAll(ingredientsTable, companions,
          mode: InsertMode.insertOrReplace);
    });
  }
}
