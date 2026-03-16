import 'package:flutter_test/flutter_test.dart';
import 'package:refeco/features/meal_plan/domain/entities/meal_plan.dart';

MealPlanEntry makeEntry({
  String id = 'entry-1',
  double servings = 1.0,
  double? recipeCalories = 300.0,
  String mealType = 'lunch',
  String? dishRole,
  String? leftoverItemId,
}) {
  return MealPlanEntry(
    id: id,
    mealPlanId: 'plan-1',
    recipeId: 'recipe-1',
    date: DateTime(2024, 6, 10),
    mealType: mealType,
    servings: servings,
    recipeCalories: recipeCalories,
    dishRole: dishRole,
    leftoverItemId: leftoverItemId,
  );
}

void main() {
  group('MealPlanEntry.effectiveCalories', () {
    test('recipeCalories가 null이면 null 반환', () {
      final entry = makeEntry(recipeCalories: null);
      expect(entry.effectiveCalories, isNull);
    });

    test('1인분 시 recipeCalories 그대로 반환', () {
      final entry = makeEntry(servings: 1.0, recipeCalories: 400.0);
      expect(entry.effectiveCalories, closeTo(400.0, 0.001));
    });

    test('0.5인분 시 칼로리 절반', () {
      final entry = makeEntry(servings: 0.5, recipeCalories: 300.0);
      expect(entry.effectiveCalories, closeTo(150.0, 0.001));
    });

    test('2인분 시 칼로리 2배', () {
      final entry = makeEntry(servings: 2.0, recipeCalories: 200.0);
      expect(entry.effectiveCalories, closeTo(400.0, 0.001));
    });

    test('0.25인분 시 칼로리 1/4', () {
      final entry = makeEntry(servings: 0.25, recipeCalories: 400.0);
      expect(entry.effectiveCalories, closeTo(100.0, 0.001));
    });

    test('recipeCalories가 0이면 0 반환', () {
      final entry = makeEntry(servings: 2.0, recipeCalories: 0.0);
      expect(entry.effectiveCalories, closeTo(0.0, 0.001));
    });
  });

  group('MealPlanEntry.isLeftover', () {
    test('leftoverItemId가 null이면 false', () {
      final entry = makeEntry(leftoverItemId: null);
      expect(entry.isLeftover, isFalse);
    });

    test('leftoverItemId가 설정되면 true', () {
      final entry = makeEntry(leftoverItemId: 'leftover-1');
      expect(entry.isLeftover, isTrue);
    });
  });

  group('MealPlanEntry.mealTypeLabel', () {
    test('breakfast → 아침', () {
      expect(makeEntry(mealType: 'breakfast').mealTypeLabel, '아침');
    });

    test('lunch → 점심', () {
      expect(makeEntry(mealType: 'lunch').mealTypeLabel, '점심');
    });

    test('dinner → 저녁', () {
      expect(makeEntry(mealType: 'dinner').mealTypeLabel, '저녁');
    });

    test('snack → 간식', () {
      expect(makeEntry(mealType: 'snack').mealTypeLabel, '간식');
    });

    test('알 수 없는 mealType → 그대로 반환', () {
      expect(makeEntry(mealType: 'brunch').mealTypeLabel, 'brunch');
    });
  });

  group('MealPlanEntry.dishRoleLabel', () {
    test('main → 주요리', () {
      expect(makeEntry(dishRole: 'main').dishRoleLabel, '주요리');
    });

    test('side → 반찬', () {
      expect(makeEntry(dishRole: 'side').dishRoleLabel, '반찬');
    });

    test('dessert → 간식', () {
      expect(makeEntry(dishRole: 'dessert').dishRoleLabel, '간식');
    });

    test('null → 빈 문자열', () {
      expect(makeEntry(dishRole: null).dishRoleLabel, '');
    });

    test('알 수 없는 role → 빈 문자열', () {
      expect(makeEntry(dishRole: 'unknown').dishRoleLabel, '');
    });
  });
}
