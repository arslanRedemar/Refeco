import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:refeco/features/fridge/domain/entities/fridge_item.dart';
import 'package:refeco/features/fridge/domain/repositories/fridge_repository.dart';
import 'package:refeco/features/fridge/domain/usecases/get_expiring_items.dart';

class MockFridgeRepository extends Mock implements FridgeRepository {}

void main() {
  late MockFridgeRepository mockRepo;
  late GetExpiringItems useCase;

  setUp(() {
    mockRepo = MockFridgeRepository();
    useCase = GetExpiringItems(mockRepo);
  });

  group('GetExpiringItems', () {
    test('기본 withinDays=3으로 repository 호출', () async {
      when(() => mockRepo.getExpiringItems(withinDays: any(named: 'withinDays')))
          .thenAnswer((_) async => []);

      await useCase.execute();

      verify(() => mockRepo.getExpiringItems(withinDays: 3)).called(1);
    });

    test('커스텀 withinDays 전달', () async {
      when(() => mockRepo.getExpiringItems(withinDays: any(named: 'withinDays')))
          .thenAnswer((_) async => []);

      await useCase.execute(withinDays: 7);

      verify(() => mockRepo.getExpiringItems(withinDays: 7)).called(1);
    });

    test('임박 재료 목록 반환', () async {
      final now = DateTime.now();
      final expiringItem = FridgeItem(
        id: 'i-1',
        ingredientId: 'ing-1',
        quantity: 1.0,
        unit: 'g',
        expirationDate: now.add(const Duration(days: 2)),
        addedAt: now,
        updatedAt: now,
      );

      when(() => mockRepo.getExpiringItems(withinDays: any(named: 'withinDays')))
          .thenAnswer((_) async => [expiringItem]);

      final result = await useCase.execute();

      expect(result, [expiringItem]);
    });
  });
}
