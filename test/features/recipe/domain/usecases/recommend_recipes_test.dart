import 'package:flutter_test/flutter_test.dart';
import 'package:refeco/features/fridge/domain/entities/fridge_item.dart';
import 'package:refeco/features/recipe/domain/entities/recipe.dart';
import 'package:refeco/features/recipe/domain/entities/recipe_ingredient.dart';
import 'package:refeco/features/recipe/domain/usecases/recommend_recipes.dart';

void main() {
  late RecommendRecipes useCase;

  final now = DateTime(2024, 6, 1);

  Recipe makeRecipe({
    required String id,
    required String name,
    String mealType = 'lunch',
    List<RecipeIngredient> ingredients = const [],
  }) {
    return Recipe(
      id: id,
      name: name,
      category: '한식',
      mealTypes: [mealType],
      createdAt: now,
      ingredients: ingredients,
    );
  }

  RecipeIngredient makeIngredient(
    String id,
    String ingredientId, {
    bool isOptional = false,
  }) {
    return RecipeIngredient(
      id: id,
      recipeId: 'r',
      ingredientId: ingredientId,
      quantity: 100,
      unit: 'g',
      isOptional: isOptional,
    );
  }

  FridgeItem makeFridgeItem(String ingredientId) {
    return FridgeItem(
      id: 'fi-$ingredientId',
      ingredientId: ingredientId,
      quantity: 1.0,
      unit: 'g',
      addedAt: now,
      updatedAt: now,
    );
  }

  setUp(() {
    useCase = RecommendRecipes();
  });

  group('RecommendRecipes', () {
    test('레시피가 없으면 빈 목록 반환', () {
      final result = useCase.execute(
        allRecipes: [],
        fridgeItems: [makeFridgeItem('ing-1')],
      );

      expect(result, isEmpty);
    });

    test('냉장고가 비어도 레시피 반환 (재료 없으면 0점)', () {
      final recipes = [makeRecipe(id: 'r-1', name: '김치찌개')];

      final result = useCase.execute(
        allRecipes: recipes,
        fridgeItems: [],
      );

      expect(result, isNotEmpty);
    });

    test('mealType 필터 적용', () {
      final recipes = [
        makeRecipe(id: 'r-1', name: '아침죽', mealType: 'breakfast'),
        makeRecipe(id: 'r-2', name: '점심국', mealType: 'lunch'),
        makeRecipe(id: 'r-3', name: '저녁밥', mealType: 'dinner'),
      ];

      final result = useCase.execute(
        allRecipes: recipes,
        fridgeItems: [],
        mealType: 'lunch',
      );

      expect(result.length, 1);
      expect(result.first.recipe.mealTypes, contains('lunch'));
    });

    test('재료 매칭률 높은 레시피가 상위에 위치', () {
      final fullyMatchedRecipe = makeRecipe(
        id: 'r-full',
        name: '완전매칭',
        ingredients: [
          makeIngredient('i1', 'ing-1'),
          makeIngredient('i2', 'ing-2'),
        ],
      );
      final noMatchRecipe = makeRecipe(
        id: 'r-none',
        name: '매칭없음',
        ingredients: [
          makeIngredient('i3', 'ing-99'),
        ],
      );

      final fridgeItems = [
        makeFridgeItem('ing-1'),
        makeFridgeItem('ing-2'),
      ];

      final result = useCase.execute(
        allRecipes: [noMatchRecipe, fullyMatchedRecipe],
        fridgeItems: fridgeItems,
      );

      expect(result.first.recipe.id, 'r-full');
    });

    test('limit 개수만큼만 반환', () {
      final recipes = List.generate(
        20,
        (i) => makeRecipe(id: 'r-$i', name: '레시피$i'),
      );

      final result = useCase.execute(
        allRecipes: recipes,
        fridgeItems: [],
        limit: 5,
      );

      expect(result.length, 5);
    });

    test('결과에 matchingScore, nutritionTier 포함', () {
      final recipe = makeRecipe(
        id: 'r-1',
        name: '김치찌개',
        ingredients: [makeIngredient('i1', 'ing-1')],
      );

      final result = useCase.execute(
        allRecipes: [recipe],
        fridgeItems: [makeFridgeItem('ing-1')],
      );

      expect(result.first.matchingScore, greaterThan(0));
      expect(result.first.nutritionTier, isNotNull);
    });

    test('필수 재료 전체 매칭 시 matchingScore >= 0.6', () {
      final recipe = makeRecipe(
        id: 'r-1',
        name: '테스트',
        ingredients: [
          makeIngredient('i1', 'ing-1'), // 필수
          makeIngredient('i2', 'ing-2'), // 필수
        ],
      );

      final result = useCase.execute(
        allRecipes: [recipe],
        fridgeItems: [makeFridgeItem('ing-1'), makeFridgeItem('ing-2')],
      );

      // 필수 재료 2개 모두 매칭 + 선택 재료 없음 (만점) → 1.0
      expect(result.first.matchingScore, closeTo(1.0, 0.01));
    });
  });
}
