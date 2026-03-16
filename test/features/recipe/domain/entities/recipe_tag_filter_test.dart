import 'package:flutter_test/flutter_test.dart';
import 'package:refeco/features/recipe/domain/entities/recipe.dart';

/// 레시피 태그 필터링 로직 단위 테스트
///
/// recipe_list_screen.dart의 태그 필터 로직을 순수 함수로 추출해 검증합니다.
List<Recipe> applyTagFilter(List<Recipe> recipes, List<String> tagFilters) {
  if (tagFilters.isEmpty) return recipes;
  return recipes
      .where((r) => tagFilters.every((t) => r.tags.contains(t)))
      .toList();
}

void main() {
  final now = DateTime(2024, 6, 1);

  Recipe makeRecipe({required String id, List<String> tags = const []}) {
    return Recipe(
      id: id,
      name: 'Recipe $id',
      category: '한식',
      mealTypes: ['lunch'],
      tags: tags,
      createdAt: now,
    );
  }

  group('레시피 태그 필터', () {
    test('태그 필터 비어있으면 전체 반환', () {
      final recipes = [
        makeRecipe(id: '1', tags: []),
        makeRecipe(id: '2', tags: ['채식']),
      ];

      final result = applyTagFilter(recipes, []);
      expect(result.length, 2);
    });

    test('단일 태그 필터 적용', () {
      final recipes = [
        makeRecipe(id: '1', tags: ['채식']),
        makeRecipe(id: '2', tags: ['할랄']),
        makeRecipe(id: '3', tags: []),
      ];

      final result = applyTagFilter(recipes, ['채식']);
      expect(result.length, 1);
      expect(result.first.id, '1');
    });

    test('다중 태그 필터 - 교집합(AND) 방식', () {
      final recipes = [
        makeRecipe(id: '1', tags: ['채식', '할랄', '저염식']),
        makeRecipe(id: '2', tags: ['채식']),
        makeRecipe(id: '3', tags: ['할랄']),
        makeRecipe(id: '4', tags: []),
      ];

      final result = applyTagFilter(recipes, ['채식', '할랄']);
      expect(result.length, 1);
      expect(result.first.id, '1');
    });

    test('조건에 맞는 레시피 없으면 빈 목록', () {
      final recipes = [
        makeRecipe(id: '1', tags: ['채식']),
      ];

      final result = applyTagFilter(recipes, ['비건']);
      expect(result, isEmpty);
    });

    test('모든 레시피가 조건 충족 시 전부 반환', () {
      final recipes = [
        makeRecipe(id: '1', tags: ['저염식', '채식']),
        makeRecipe(id: '2', tags: ['저염식', '비건']),
        makeRecipe(id: '3', tags: ['저염식', '고단백']),
      ];

      final result = applyTagFilter(recipes, ['저염식']);
      expect(result.length, 3);
    });
  });

  group('Recipe 엔티티 - 태그 필드', () {
    test('tags 기본값은 빈 리스트', () {
      final recipe = Recipe(
        id: 'r-1',
        name: '테스트',
        category: '한식',
        createdAt: now,
      );
      expect(recipe.tags, isEmpty);
    });

    test('태그를 포함한 레시피 생성', () {
      final recipe = Recipe(
        id: 'r-1',
        name: '채식 레시피',
        category: '한식',
        tags: ['채식', '비건', '저염식'],
        createdAt: now,
      );
      expect(recipe.tags, containsAll(['채식', '비건', '저염식']));
      expect(recipe.tags.length, 3);
    });

    test('copyWith로 태그 업데이트', () {
      final original = makeRecipe(id: '1', tags: ['채식']);
      final updated = original.copyWith(tags: ['채식', '비건']);

      expect(original.tags.length, 1);
      expect(updated.tags.length, 2);
      expect(updated.tags, contains('비건'));
    });
  });
}
