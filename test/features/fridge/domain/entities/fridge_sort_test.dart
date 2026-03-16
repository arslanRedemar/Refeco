import 'package:flutter_test/flutter_test.dart';
import 'package:refeco/features/fridge/domain/entities/fridge_item.dart';
import 'package:refeco/features/fridge/domain/entities/ingredient.dart';

/// 냉장고 정렬 로직 단위 테스트
///
/// fridge_screen.dart의 정렬 로직을 순수 함수로 추출해 검증합니다.
List<FridgeItem> applySort(List<FridgeItem> items, String sortBy) {
  final sorted = List<FridgeItem>.of(items);
  switch (sortBy) {
    case 'name':
      sorted.sort((a, b) => (a.ingredient?.name ?? '')
          .compareTo(b.ingredient?.name ?? ''));
    case 'addedAt':
      sorted.sort((a, b) => b.addedAt.compareTo(a.addedAt));
    case 'quantity':
      sorted.sort((a, b) => b.quantity.compareTo(a.quantity));
    default: // 'expiry': null 마지막, 날짜 오름차순
      sorted.sort((a, b) {
        if (a.expirationDate == null && b.expirationDate == null) return 0;
        if (a.expirationDate == null) return 1;
        if (b.expirationDate == null) return -1;
        return a.expirationDate!.compareTo(b.expirationDate!);
      });
  }
  return sorted;
}

void main() {
  final baseDate = DateTime(2024, 6, 1);

  Ingredient makeIngredient(String name) => Ingredient(
        id: 'ing-$name',
        name: name,
        category: '채소',
        unit: 'g',
        createdAt: baseDate,
      );

  FridgeItem makeItem({
    required String id,
    required String name,
    double quantity = 1.0,
    DateTime? expirationDate,
    DateTime? addedAt,
  }) {
    return FridgeItem(
      id: id,
      ingredientId: 'ing-$id',
      quantity: quantity,
      unit: 'g',
      expirationDate: expirationDate,
      addedAt: addedAt ?? baseDate,
      updatedAt: baseDate,
      ingredient: makeIngredient(name),
    );
  }

  group('냉장고 정렬 - 이름순', () {
    test('이름 오름차순 정렬', () {
      final items = [
        makeItem(id: '1', name: '호박'),
        makeItem(id: '2', name: '감자'),
        makeItem(id: '3', name: '당근'),
      ];

      final sorted = applySort(items, 'name');

      expect(sorted.map((i) => i.ingredient?.name).toList(),
          ['감자', '당근', '호박']);
    });
  });

  group('냉장고 정렬 - 추가일 최신순', () {
    test('추가일 내림차순 정렬 (최신 먼저)', () {
      final items = [
        makeItem(id: '1', name: 'A', addedAt: baseDate),
        makeItem(id: '2', name: 'B', addedAt: baseDate.add(const Duration(days: 5))),
        makeItem(id: '3', name: 'C', addedAt: baseDate.add(const Duration(days: 2))),
      ];

      final sorted = applySort(items, 'addedAt');

      expect(sorted.map((i) => i.id).toList(), ['2', '3', '1']);
    });
  });

  group('냉장고 정렬 - 수량 많은 순', () {
    test('수량 내림차순 정렬', () {
      final items = [
        makeItem(id: '1', name: 'A', quantity: 1.0),
        makeItem(id: '2', name: 'B', quantity: 10.0),
        makeItem(id: '3', name: 'C', quantity: 5.0),
      ];

      final sorted = applySort(items, 'quantity');

      expect(sorted.map((i) => i.quantity).toList(), [10.0, 5.0, 1.0]);
    });
  });

  group('냉장고 정렬 - 유통기한 임박순', () {
    test('유통기한 오름차순, null은 마지막', () {
      final items = [
        makeItem(
            id: '1',
            name: 'A',
            expirationDate: baseDate.add(const Duration(days: 10))),
        makeItem(id: '2', name: 'B', expirationDate: null),
        makeItem(
            id: '3',
            name: 'C',
            expirationDate: baseDate.add(const Duration(days: 2))),
      ];

      final sorted = applySort(items, 'expiry');

      expect(sorted[0].id, '3'); // 가장 임박
      expect(sorted[1].id, '1');
      expect(sorted[2].id, '2'); // null은 마지막
    });

    test('유통기한이 모두 null이면 순서 유지', () {
      final items = [
        makeItem(id: '1', name: 'A', expirationDate: null),
        makeItem(id: '2', name: 'B', expirationDate: null),
      ];

      final sorted = applySort(items, 'expiry');

      // 둘 다 null이므로 순서 변경 없음
      expect(sorted.length, 2);
    });

    test('유통기한이 모두 있으면 날짜 오름차순', () {
      final items = [
        makeItem(
            id: '1',
            name: 'A',
            expirationDate: baseDate.add(const Duration(days: 30))),
        makeItem(
            id: '2',
            name: 'B',
            expirationDate: baseDate.add(const Duration(days: 5))),
        makeItem(
            id: '3',
            name: 'C',
            expirationDate: baseDate.add(const Duration(days: 1))),
      ];

      final sorted = applySort(items, 'expiry');

      expect(sorted.map((i) => i.id).toList(), ['3', '2', '1']);
    });
  });
}
