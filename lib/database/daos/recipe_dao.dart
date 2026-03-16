import 'package:drift/drift.dart';

import '../app_database.dart';
import '../tables/recipes_table.dart';
import '../tables/recipe_ingredients_table.dart';
import '../tables/ingredients_table.dart';
import '../tables/nutrition_info_table.dart';

part 'recipe_dao.g.dart';

class RecipeWithDetails {
  final RecipesTableData recipe;
  final List<RecipeIngredientWithInfo> ingredients;
  final NutritionInfoTableData? nutritionInfo;

  RecipeWithDetails({
    required this.recipe,
    required this.ingredients,
    this.nutritionInfo,
  });
}

class RecipeIngredientWithInfo {
  final RecipeIngredientsTableData recipeIngredient;
  final IngredientsTableData ingredient;

  RecipeIngredientWithInfo({
    required this.recipeIngredient,
    required this.ingredient,
  });
}

@DriftAccessor(tables: [
  RecipesTable,
  RecipeIngredientsTable,
  IngredientsTable,
  NutritionInfoTable,
])
class RecipeDao extends DatabaseAccessor<AppDatabase>
    with _$RecipeDaoMixin {
  RecipeDao(super.db);

  Stream<List<RecipesTableData>> watchAll() =>
      select(recipesTable).watch();

  Future<List<RecipesTableData>> getAll() =>
      select(recipesTable).get();

  Future<RecipesTableData?> getById(String id) =>
      (select(recipesTable)..where((t) => t.id.equals(id)))
          .getSingleOrNull();

  Future<List<RecipesTableData>> getByMealType(String mealType) =>
      (select(recipesTable)
            ..where((t) => t.mealType.like('%"$mealType"%')))
          .get();

  Future<List<RecipeIngredientsTableData>> getIngredientsByRecipeId(String recipeId) =>
      (select(recipeIngredientsTable)
            ..where((t) => t.recipeId.equals(recipeId)))
          .get();

  Future<NutritionInfoTableData?> getNutritionByRecipeId(String recipeId) =>
      (select(nutritionInfoTable)
            ..where((t) => t.recipeId.equals(recipeId)))
          .getSingleOrNull();

  Future<RecipeWithDetails?> getRecipeWithDetails(String id) async {
    final recipe = await getById(id);
    if (recipe == null) return null;

    final recipeIngredients = await getIngredientsByRecipeId(id);
    final ingredientIds =
        recipeIngredients.map((ri) => ri.ingredientId).toList();

    final ingredients = await (select(ingredientsTable)
          ..where((t) => t.id.isIn(ingredientIds)))
        .get();

    final ingredientMap = {for (final i in ingredients) i.id: i};

    final detailedIngredients = recipeIngredients.map((ri) {
      final ingredient = ingredientMap[ri.ingredientId];
      if (ingredient == null) return null;
      return RecipeIngredientWithInfo(
        recipeIngredient: ri,
        ingredient: ingredient,
      );
    }).whereType<RecipeIngredientWithInfo>().toList();

    final nutritionInfo = await getNutritionByRecipeId(id);

    return RecipeWithDetails(
      recipe: recipe,
      ingredients: detailedIngredients,
      nutritionInfo: nutritionInfo,
    );
  }

  Future<int> insertRecipe(RecipesTableCompanion companion) =>
      into(recipesTable).insert(companion);

  Future<bool> updateRecipe(RecipesTableData recipe) =>
      (update(recipesTable)..where((t) => t.id.equals(recipe.id)))
          .write(RecipesTableCompanion(
            name: Value(recipe.name),
            description: Value(recipe.description),
            category: Value(recipe.category),
            mealType: Value(recipe.mealType),
            servings: Value(recipe.servings),
            cookingTimeMinutes: Value(recipe.cookingTimeMinutes),
            instructions: Value(recipe.instructions),
            tags: Value(recipe.tags),
            imageUrl: Value(recipe.imageUrl),
            isUserCreated: Value(recipe.isUserCreated),
          ))
          .then((n) => n > 0);

  Future<int> deleteRecipe(String id) =>
      (delete(recipesTable)..where((t) => t.id.equals(id))).go();

  Future<void> insertRecipeIngredient(
          RecipeIngredientsTableCompanion companion) =>
      into(recipeIngredientsTable).insert(companion);

  Future<void> insertNutritionInfo(NutritionInfoTableCompanion companion) =>
      into(nutritionInfoTable).insert(companion);

  Future<int> deleteIngredientsByRecipeId(String recipeId) =>
      (delete(recipeIngredientsTable)
            ..where((t) => t.recipeId.equals(recipeId)))
          .go();

  Future<void> upsertNutritionInfo(NutritionInfoTableCompanion companion) async {
    if (companion.recipeId.present) {
      await (delete(nutritionInfoTable)
            ..where((t) => t.recipeId.equals(companion.recipeId.value)))
          .go();
    }
    await into(nutritionInfoTable).insert(companion);
  }

  Future<int> deleteNutritionByRecipeId(String recipeId) =>
      (delete(nutritionInfoTable)..where((t) => t.recipeId.equals(recipeId)))
          .go();

  /// 필터 조건과 LIMIT/OFFSET을 적용해 레시피 한 페이지를 반환한다.
  ///
  /// - [searchQuery]: 이름에 포함되는 문자열 검색 (빈 문자열이면 무시)
  /// - [category]: 카테고리 필터 ('all'이면 무시)
  /// - [mealType]: 식사 유형 필터 ('all'이면 무시, JSON 배열 LIKE 검색)
  Future<List<RecipesTableData>> getPageFiltered({
    required int limit,
    required int offset,
    String searchQuery = '',
    String category = 'all',
    String mealType = 'all',
  }) {
    final query = select(recipesTable);
    query.where((t) {
      final conditions = <Expression<bool>>[];
      if (searchQuery.isNotEmpty) {
        conditions.add(t.name.like('%$searchQuery%'));
      }
      if (category != 'all') {
        conditions.add(t.category.equals(category));
      }
      if (mealType != 'all') {
        conditions.add(t.mealType.like('%"$mealType"%'));
      }
      if (conditions.isEmpty) return const Constant(true);
      return conditions.reduce((a, b) => a & b);
    });
    query.limit(limit, offset: offset);
    return query.get();
  }

  Future<void> insertAll(List<RecipesTableCompanion> companions) async {
    await batch((batch) {
      batch.insertAll(recipesTable, companions,
          mode: InsertMode.insertOrIgnore);
    });
  }

  Future<void> insertAllIngredients(
      List<RecipeIngredientsTableCompanion> companions) async {
    await batch((batch) {
      batch.insertAll(recipeIngredientsTable, companions,
          mode: InsertMode.insertOrIgnore);
    });
  }

  /// 여러 레시피 ID에 대한 재료 정보를 한 번에 조회한다 (N+1 방지).
  ///
  /// recipe_ingredients + ingredients 조인 결과를 모두 반환한다.
  Future<List<RecipeIngredientWithInfo>> getIngredientsByRecipeIds(
      List<String> recipeIds) async {
    if (recipeIds.isEmpty) return [];

    final recipeIngredients = await (select(recipeIngredientsTable)
          ..where((t) => t.recipeId.isIn(recipeIds)))
        .get();

    if (recipeIngredients.isEmpty) return [];

    final ingredientIds =
        recipeIngredients.map((ri) => ri.ingredientId).toSet().toList();
    final ingredients = await (select(ingredientsTable)
          ..where((t) => t.id.isIn(ingredientIds)))
        .get();

    final ingredientMap = {for (final i in ingredients) i.id: i};

    return recipeIngredients
        .map((ri) {
          final ingredient = ingredientMap[ri.ingredientId];
          if (ingredient == null) return null;
          return RecipeIngredientWithInfo(
            recipeIngredient: ri,
            ingredient: ingredient,
          );
        })
        .whereType<RecipeIngredientWithInfo>()
        .toList();
  }

  /// 여러 레시피 ID에 대한 영양 정보를 한 번에 조회한다 (N+1 방지).
  Future<List<NutritionInfoTableData>> getNutritionsByRecipeIds(
      List<String> recipeIds) async {
    if (recipeIds.isEmpty) return [];

    return (select(nutritionInfoTable)
          ..where((t) => t.recipeId.isIn(recipeIds)))
        .get();
  }
}
