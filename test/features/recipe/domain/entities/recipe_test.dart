import 'package:flutter_test/flutter_test.dart';
import 'package:refeco/features/recipe/domain/entities/recipe.dart';

void main() {
  Recipe makeRecipe({required String mealType}) {
    return Recipe(
      id: 'r-1',
      name: '테스트 레시피',
      category: '한식',
      mealTypes: [mealType],
      createdAt: DateTime(2024, 1, 1),
    );
  }

  group('Recipe.mealTypeLabel', () {
    test('breakfast → 아침', () {
      expect(makeRecipe(mealType: 'breakfast').mealTypeLabel, '아침');
    });

    test('lunch → 점심', () {
      expect(makeRecipe(mealType: 'lunch').mealTypeLabel, '점심');
    });

    test('dinner → 저녁', () {
      expect(makeRecipe(mealType: 'dinner').mealTypeLabel, '저녁');
    });

    test('snack → 간식', () {
      expect(makeRecipe(mealType: 'snack').mealTypeLabel, '간식');
    });

    test('알 수 없는 값은 원본 반환', () {
      expect(makeRecipe(mealType: 'brunch').mealTypeLabel, 'brunch');
    });
  });
}
