import 'package:drift/drift.dart' hide isNull, isNotNull;
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:refeco/database/app_database.dart';
import 'package:refeco/features/recipe/data/repositories/recipe_repository_impl.dart';
import 'package:refeco/features/recipe/domain/entities/nutrition_info.dart';
import 'package:refeco/features/recipe/domain/entities/recipe.dart';
import 'package:refeco/features/recipe/domain/entities/recipe_ingredient.dart';

/// 닭가슴살: 100g당 칼로리 165kcal, 단백질 31g
const _ingredientId = 'ing_chicken';

/// 재료 영양 데이터가 전혀 없는 재료 (계산 불가)
const _ingredientZeroId = 'ing_zero';

void main() {
  late AppDatabase database;
  late RecipeRepositoryImpl repo;

  setUp(() async {
    database = AppDatabase(NativeDatabase.memory());
    repo = RecipeRepositoryImpl(database.recipeDao);

    // 영양 데이터가 있는 재료 삽입
    await database.into(database.ingredientsTable).insert(
          IngredientsTableCompanion(
            id: const Value(_ingredientId),
            name: const Value('닭가슴살'),
            category: const Value('육류'),
            unit: const Value('g'),
            caloriesPer100g: const Value(165.0),
            proteinPer100g: const Value(31.0),
            fatPer100g: const Value(3.6),
            carbohydratesPer100g: const Value(0.0),
          ),
        );

    // 영양 데이터가 없는 재료 삽입 (calories=0, protein=0, carbs=0)
    await database.into(database.ingredientsTable).insert(
          const IngredientsTableCompanion(
            id: Value(_ingredientZeroId),
            name: Value('소금'),
            category: Value('조미료'),
            unit: Value('g'),
          ),
        );
  });

  tearDown(() async => database.close());

  // ── 헬퍼 ─────────────────────────────────────────────────────────────

  Recipe _makeRecipe({
    required String id,
    bool isUserCreated = true,
    List<RecipeIngredient> ingredients = const [],
    NutritionInfo? nutritionInfo,
    int servings = 2,
  }) {
    return Recipe(
      id: id,
      name: 'Test $id',
      category: '한식',
      createdAt: DateTime(2024),
      isUserCreated: isUserCreated,
      ingredients: ingredients,
      nutritionInfo: nutritionInfo,
      servings: servings,
    );
  }

  RecipeIngredient _makeIngredient({
    required String recipeId,
    required String ingredientId,
    double quantity = 200,
    String unit = 'g',
  }) {
    return RecipeIngredient(
      id: 'ri_${ingredientId}_$recipeId',
      recipeId: recipeId,
      ingredientId: ingredientId,
      quantity: quantity,
      unit: unit,
    );
  }

  // ── addRecipe 테스트 ──────────────────────────────────────────────────

  group('addRecipe - 영양 정보 저장 전략', () {
    test('isUserCreated=true이고 계산 가능한 재료가 있으면 nutrition_info에 저장한다', () async {
      const recipeId = 'recipe_user_1';
      final recipe = _makeRecipe(
        id: recipeId,
        isUserCreated: true,
        servings: 2,
        ingredients: [
          _makeIngredient(
            recipeId: recipeId,
            ingredientId: _ingredientId,
            quantity: 200, // 200g → 330kcal total ÷ 2 = 165kcal/serving
          ),
        ],
      );

      await repo.addRecipe(recipe);

      final saved = await database.recipeDao.getNutritionByRecipeId(recipeId);
      expect(saved, isNotNull);
      // 닭가슴살 200g: 165 * (200/100) / 2인분 = 165 kcal
      expect(saved!.calories, closeTo(165.0, 1.0));
      expect(saved.protein, closeTo(31.0, 1.0));
    });

    test('isUserCreated=false이면 nutrition_info에 저장하지 않는다', () async {
      const recipeId = 'recipe_seed_1';
      final recipe = _makeRecipe(
        id: recipeId,
        isUserCreated: false,
        ingredients: [
          _makeIngredient(
            recipeId: recipeId,
            ingredientId: _ingredientId,
            quantity: 200,
          ),
        ],
      );

      await repo.addRecipe(recipe);

      final saved = await database.recipeDao.getNutritionByRecipeId(recipeId);
      expect(saved, isNull);
    });

    test('nutritionInfo가 명시적으로 제공되면 계산 없이 그대로 저장한다', () async {
      const recipeId = 'recipe_manual_1';
      const manualCalories = 999.0;
      final recipe = _makeRecipe(
        id: recipeId,
        isUserCreated: true,
        nutritionInfo: const NutritionInfo(
          id: 'n_$recipeId',
          recipeId: recipeId,
          calories: manualCalories,
          protein: 50.0,
        ),
      );

      await repo.addRecipe(recipe);

      final saved = await database.recipeDao.getNutritionByRecipeId(recipeId);
      expect(saved, isNotNull);
      expect(saved!.calories, manualCalories);
      expect(saved.protein, 50.0);
    });

    test('isUserCreated=true이지만 계산 가능한 재료가 없으면 저장하지 않는다', () async {
      const recipeId = 'recipe_nonutr_1';
      final recipe = _makeRecipe(
        id: recipeId,
        isUserCreated: true,
        ingredients: [
          _makeIngredient(
            recipeId: recipeId,
            ingredientId: _ingredientZeroId, // 영양 데이터 0
            quantity: 5,
          ),
        ],
      );

      await repo.addRecipe(recipe);

      final saved = await database.recipeDao.getNutritionByRecipeId(recipeId);
      expect(saved, isNull);
    });
  });

  // ── updateRecipe 테스트 ───────────────────────────────────────────────

  group('updateRecipe - 영양 정보 upsert 전략', () {
    test('isUserCreated=true이면 재료 변경 시 영양 정보가 갱신된다', () async {
      const recipeId = 'recipe_update_1';

      // 1차 등록: 100g
      final recipe = _makeRecipe(
        id: recipeId,
        isUserCreated: true,
        servings: 1,
        ingredients: [
          _makeIngredient(
            recipeId: recipeId,
            ingredientId: _ingredientId,
            quantity: 100, // 100g → 165kcal
          ),
        ],
      );
      await repo.addRecipe(recipe);

      final before = await database.recipeDao.getNutritionByRecipeId(recipeId);
      expect(before, isNotNull);
      expect(before!.calories, closeTo(165.0, 1.0));

      // 2차 수정: 200g → 330kcal
      final updated = _makeRecipe(
        id: recipeId,
        isUserCreated: true,
        servings: 1,
        ingredients: [
          _makeIngredient(
            recipeId: recipeId,
            ingredientId: _ingredientId,
            quantity: 200,
          ),
        ],
      );
      await repo.updateRecipe(updated);

      final after = await database.recipeDao.getNutritionByRecipeId(recipeId);
      expect(after, isNotNull);
      expect(after!.calories, closeTo(330.0, 1.0));
    });

    test('isUserCreated=false이면 updateRecipe 후에도 nutrition_info에 저장하지 않는다', () async {
      const recipeId = 'recipe_seed_update_1';
      final recipe = _makeRecipe(
        id: recipeId,
        isUserCreated: false,
        ingredients: [
          _makeIngredient(
            recipeId: recipeId,
            ingredientId: _ingredientId,
          ),
        ],
      );
      await repo.addRecipe(recipe);
      await repo.updateRecipe(recipe);

      final saved = await database.recipeDao.getNutritionByRecipeId(recipeId);
      expect(saved, isNull);
    });

    test('updateRecipe 시 재료가 계산 불가로 바뀌면 기존 nutrition_info를 삭제한다', () async {
      const recipeId = 'recipe_clear_1';

      // 1차: 계산 가능한 재료로 등록
      final recipe = _makeRecipe(
        id: recipeId,
        isUserCreated: true,
        ingredients: [
          _makeIngredient(
            recipeId: recipeId,
            ingredientId: _ingredientId,
            quantity: 100,
          ),
        ],
      );
      await repo.addRecipe(recipe);
      expect(
        await database.recipeDao.getNutritionByRecipeId(recipeId),
        isNotNull,
      );

      // 2차: 계산 불가 재료로 교체
      final updated = _makeRecipe(
        id: recipeId,
        isUserCreated: true,
        ingredients: [
          _makeIngredient(
            recipeId: recipeId,
            ingredientId: _ingredientZeroId,
            quantity: 5,
          ),
        ],
      );
      await repo.updateRecipe(updated);

      final after = await database.recipeDao.getNutritionByRecipeId(recipeId);
      expect(after, isNull); // 기존 레코드 삭제됨
    });
  });
}
