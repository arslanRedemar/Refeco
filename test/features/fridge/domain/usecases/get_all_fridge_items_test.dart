import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:refeco/features/fridge/domain/entities/fridge_item.dart';
import 'package:refeco/features/fridge/domain/repositories/fridge_repository.dart';
import 'package:refeco/features/fridge/domain/usecases/get_all_fridge_items.dart';

class MockFridgeRepository extends Mock implements FridgeRepository {}

void main() {
  late MockFridgeRepository mockRepo;
  late GetAllFridgeItems useCase;

  setUp(() {
    mockRepo = MockFridgeRepository();
    useCase = GetAllFridgeItems(mockRepo);
  });

  group('GetAllFridgeItems', () {
    test('repository.watchAllItems() 스트림을 그대로 반환', () async {
      final now = DateTime(2024, 6, 1);
      final items = [
        FridgeItem(
          id: 'i-1',
          ingredientId: 'ing-1',
          quantity: 1.0,
          unit: 'kg',
          addedAt: now,
          updatedAt: now,
        ),
      ];

      when(() => mockRepo.watchAllItems()).thenAnswer((_) => Stream.value(items));

      final stream = useCase.execute();
      final result = await stream.first;

      expect(result, items);
      verify(() => mockRepo.watchAllItems()).called(1);
    });

    test('빈 목록도 정상 반환', () async {
      when(() => mockRepo.watchAllItems()).thenAnswer((_) => Stream.value([]));

      final result = await useCase.execute().first;

      expect(result, isEmpty);
    });

    test('스트림에서 에러 발생 시 전파', () async {
      when(() => mockRepo.watchAllItems())
          .thenAnswer((_) => Stream.error(Exception('스트림 오류')));

      expect(useCase.execute(), emitsError(isA<Exception>()));
    });
  });
}
