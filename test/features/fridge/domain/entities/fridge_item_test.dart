import 'package:flutter_test/flutter_test.dart';
import 'package:refeco/features/fridge/domain/entities/fridge_item.dart';

void main() {
  final baseNow = DateTime.now();

  FridgeItem makeItem({DateTime? expirationDate, String storageLocation = 'refrigerator'}) {
    return FridgeItem(
      id: 'test-id',
      ingredientId: 'ing-1',
      quantity: 1.0,
      unit: 'kg',
      expirationDate: expirationDate,
      storageLocation: storageLocation,
      addedAt: baseNow,
      updatedAt: baseNow,
    );
  }

  group('FridgeItem.isExpired', () {
    test('유통기한 없으면 false', () {
      final item = makeItem(expirationDate: null);
      expect(item.isExpired, isFalse);
    });

    test('유통기한이 과거면 true', () {
      final item = makeItem(expirationDate: baseNow.subtract(const Duration(days: 1)));
      expect(item.isExpired, isTrue);
    });

    test('유통기한이 미래면 false', () {
      final item = makeItem(expirationDate: baseNow.add(const Duration(days: 1)));
      expect(item.isExpired, isFalse);
    });
  });

  group('FridgeItem.isExpiringSoon', () {
    test('유통기한 없으면 false', () {
      final item = makeItem(expirationDate: null);
      expect(item.isExpiringSoon, isFalse);
    });

    test('이미 만료된 재료는 false (임박 아님)', () {
      final item = makeItem(expirationDate: baseNow.subtract(const Duration(days: 1)));
      expect(item.isExpiringSoon, isFalse);
    });

    test('2일 후 만료 → true', () {
      final item = makeItem(expirationDate: baseNow.add(const Duration(days: 2)));
      expect(item.isExpiringSoon, isTrue);
    });

    test('정확히 3일 후 만료 → true', () {
      final item = makeItem(expirationDate: baseNow.add(const Duration(days: 3)));
      expect(item.isExpiringSoon, isTrue);
    });

    test('4일 후 만료 → false', () {
      final item = makeItem(expirationDate: baseNow.add(const Duration(days: 4)));
      expect(item.isExpiringSoon, isFalse);
    });
  });

  group('FridgeItem.storageLocationLabel', () {
    test('refrigerator → 냉장', () {
      expect(makeItem(storageLocation: 'refrigerator').storageLocationLabel, '냉장');
    });

    test('freezer → 냉동', () {
      expect(makeItem(storageLocation: 'freezer').storageLocationLabel, '냉동');
    });

    test('room_temp → 실온', () {
      expect(makeItem(storageLocation: 'room_temp').storageLocationLabel, '실온');
    });

    test('알 수 없는 값은 원본 반환', () {
      expect(makeItem(storageLocation: 'custom').storageLocationLabel, 'custom');
    });
  });
}
