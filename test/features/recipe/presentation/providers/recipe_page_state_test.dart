import 'package:flutter_test/flutter_test.dart';

import 'package:refeco/features/recipe/domain/entities/nutrition_info.dart';
import 'package:refeco/features/recipe/domain/entities/recipe.dart';
import 'package:refeco/features/recipe/presentation/providers/recipe_providers.dart';

Recipe _makeRecipe({
  required String id,
  int cookingTime = 30,
  double? calories,
  List<String> tags = const [],
}) {
  return Recipe(
    id: id,
    name: 'Recipe $id',
    category: '한식',
    createdAt: DateTime(2024),
    cookingTimeMinutes: cookingTime,
    tags: tags,
    nutritionInfo: calories == null
        ? null
        : NutritionInfo(
            id: 'n_$id',
            recipeId: id,
            calories: calories,
          ),
  );
}

void main() {
  final r1 = _makeRecipe(id: 'r1', cookingTime: 30, calories: 500, tags: ['채식']);
  final r2 = _makeRecipe(id: 'r2', cookingTime: 10, calories: 200, tags: ['채식', '저칼로리']);
  final r3 = _makeRecipe(id: 'r3', cookingTime: 45, calories: null, tags: ['고단백']);
  final recipes = [r1, r2, r3];

  group('RecipePageState.displayRecipes', () {
    group('태그 필터', () {
      test('tags가 비어 있으면 전체 레시피를 그대로 반환한다', () {
        final state = RecipePageState(recipes: recipes);
        expect(state.displayRecipes, equals(recipes));
      });

      test('단일 태그: 해당 태그를 포함한 레시피만 반환한다', () {
        final state = RecipePageState(recipes: recipes, tags: const ['채식']);
        final result = state.displayRecipes;
        expect(result.length, 2);
        expect(result.map((r) => r.id), containsAll(['r1', 'r2']));
      });

      test('다중 태그(AND): 모든 태그를 포함한 레시피만 반환한다', () {
        final state = RecipePageState(recipes: recipes, tags: const ['채식', '저칼로리']);
        final result = state.displayRecipes;
        expect(result.length, 1);
        expect(result.first.id, 'r2');
      });

      test('일치하는 태그가 없으면 빈 목록을 반환한다', () {
        final state = RecipePageState(recipes: recipes, tags: const ['비건']);
        expect(state.displayRecipes, isEmpty);
      });
    });

    group('정렬', () {
      test('sortBy=time: 조리시간 오름차순으로 정렬한다', () {
        final state = RecipePageState(recipes: recipes, sortBy: 'time');
        final ids = state.displayRecipes.map((r) => r.id).toList();
        expect(ids, ['r2', 'r1', 'r3']); // 10분, 30분, 45분
      });

      test('sortBy=calories: 칼로리 오름차순, null은 맨 뒤로 간다', () {
        final state = RecipePageState(recipes: recipes, sortBy: 'calories');
        final result = state.displayRecipes;
        expect(result[0].id, 'r2'); // 200 kcal
        expect(result[1].id, 'r1'); // 500 kcal
        expect(result[2].id, 'r3'); // null → double.infinity
      });

      test('sortBy=default: 삽입 순서를 유지한다', () {
        final state = RecipePageState(recipes: recipes, sortBy: 'default');
        expect(state.displayRecipes.map((r) => r.id).toList(), ['r1', 'r2', 'r3']);
      });
    });

    group('필터 + 정렬 복합', () {
      test('태그 필터 후 정렬이 적용된다', () {
        final state = RecipePageState(
          recipes: recipes,
          tags: const ['채식'],
          sortBy: 'time',
        );
        final result = state.displayRecipes;
        expect(result.length, 2);
        expect(result[0].id, 'r2'); // 10분
        expect(result[1].id, 'r1'); // 30분
      });
    });
  });

  group('RecipePageState.copyWith', () {
    final initial = RecipePageState(
      searchQuery: 'old',
      category: '한식',
      mealType: 'breakfast',
      tags: const ['채식'],
      sortBy: 'time',
    );

    test('지정한 필드만 업데이트된다', () {
      final updated = initial.copyWith(searchQuery: 'new');
      expect(updated.searchQuery, 'new');
      expect(updated.category, '한식');
      expect(updated.mealType, 'breakfast');
      expect(updated.tags, const ['채식']);
      expect(updated.sortBy, 'time');
    });

    test('인자 없이 호출하면 모든 값이 유지된다', () {
      final copy = initial.copyWith();
      expect(copy.searchQuery, initial.searchQuery);
      expect(copy.category, initial.category);
      expect(copy.mealType, initial.mealType);
      expect(copy.tags, initial.tags);
      expect(copy.sortBy, initial.sortBy);
    });

    test('recipes 업데이트 시 다른 필드는 유지된다', () {
      final updated = initial.copyWith(recipes: [r1], nextOffset: 1, isLoadingMore: false);
      expect(updated.recipes.length, 1);
      expect(updated.nextOffset, 1);
      expect(updated.isLoadingMore, isFalse);
      expect(updated.searchQuery, 'old'); // 유지
    });
  });
}
