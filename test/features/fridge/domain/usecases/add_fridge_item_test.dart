import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:refeco/features/fridge/domain/entities/fridge_item.dart';
import 'package:refeco/features/fridge/domain/repositories/fridge_repository.dart';
import 'package:refeco/features/fridge/domain/usecases/add_fridge_item.dart';

class MockFridgeRepository extends Mock implements FridgeRepository {}

void main() {
  late MockFridgeRepository mockRepo;
  late AddFridgeItem useCase;

  final now = DateTime(2024, 6, 1);
  final testItem = FridgeItem(
    id: 'item-1',
    ingredientId: 'ing-1',
    quantity: 2.0,
    unit: 'kg',
    storageLocation: 'refrigerator',
    addedAt: now,
    updatedAt: now,
  );

  setUp(() {
    mockRepo = MockFridgeRepository();
    useCase = AddFridgeItem(mockRepo);
    registerFallbackValue(testItem);
  });

  group('AddFridgeItem', () {
    test('성공 시 repository에서 받은 id 반환', () async {
      when(() => mockRepo.addItem(any())).thenAnswer((_) async => 'item-1');

      final result = await useCase.execute(testItem);

      expect(result, 'item-1');
      verify(() => mockRepo.addItem(testItem)).called(1);
    });

    test('repository가 예외를 던지면 그대로 전파', () async {
      when(() => mockRepo.addItem(any())).thenThrow(Exception('DB 오류'));

      expect(() => useCase.execute(testItem), throwsException);
    });

    test('repository.addItem이 정확히 한 번 호출됨', () async {
      when(() => mockRepo.addItem(any())).thenAnswer((_) async => 'item-1');

      await useCase.execute(testItem);

      verify(() => mockRepo.addItem(any())).called(1);
    });
  });
}
