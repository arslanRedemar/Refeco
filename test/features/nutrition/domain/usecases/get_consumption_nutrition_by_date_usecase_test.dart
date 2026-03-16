import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:refeco/features/nutrition/domain/entities/consumption_log.dart';
import 'package:refeco/features/nutrition/domain/repositories/consumption_log_repository.dart';
import 'package:refeco/features/nutrition/domain/usecases/get_consumption_nutrition_by_date_usecase.dart';

class MockConsumptionLogRepository extends Mock
    implements ConsumptionLogRepository {}

ConsumptionLog makeLog({
  required String id,
  double calories = 0,
  double carbs = 0,
  double protein = 0,
  double fat = 0,
  double sodium = 0,
}) {
  return ConsumptionLog(
    id: id,
    date: DateTime(2024, 6, 10),
    mealType: 'lunch',
    recipeName: '테스트',
    calories: calories,
    carbohydrates: carbs,
    protein: protein,
    fat: fat,
    sodium: sodium,
    loggedAt: DateTime.now(),
  );
}

void main() {
  late MockConsumptionLogRepository mockRepo;
  late GetConsumptionNutritionByDateUseCase useCase;

  setUp(() {
    mockRepo = MockConsumptionLogRepository();
    useCase = GetConsumptionNutritionByDateUseCase(mockRepo);
  });

  group('GetConsumptionNutritionByDateUseCase', () {
    test('로그 없으면 null 반환', () async {
      when(() => mockRepo.getByDateRange(any(), any()))
          .thenAnswer((_) async => []);

      final result = await useCase.execute(DateTime(2024, 6, 10));

      expect(result, isNull);
    });

    test('단일 로그의 영양소가 그대로 반환됨', () async {
      when(() => mockRepo.getByDateRange(any(), any()))
          .thenAnswer((_) async => [
                makeLog(id: 'log-1', calories: 500, protein: 30, sodium: 800),
              ]);

      final result = await useCase.execute(DateTime(2024, 6, 10));

      expect(result, isNotNull);
      expect(result!.calories, 500.0);
      expect(result.protein, 30.0);
      expect(result.sodium, 800.0);
    });

    test('여러 로그의 영양소가 합산됨', () async {
      when(() => mockRepo.getByDateRange(any(), any()))
          .thenAnswer((_) async => [
                makeLog(id: 'log-1', calories: 300, carbs: 50, fat: 10),
                makeLog(id: 'log-2', calories: 200, carbs: 30, fat: 5),
              ]);

      final result = await useCase.execute(DateTime(2024, 6, 10));

      expect(result!.calories, 500.0);
      expect(result.carbohydrates, 80.0);
      expect(result.fat, 15.0);
    });

    test('반환된 리포트의 date가 자정으로 정규화됨', () async {
      when(() => mockRepo.getByDateRange(any(), any()))
          .thenAnswer((_) async => [makeLog(id: 'log-1', calories: 100)]);

      final result =
          await useCase.execute(DateTime(2024, 6, 10, 15, 30, 0));

      expect(result!.date, DateTime(2024, 6, 10));
    });

    test('시각 정보가 있는 날짜를 자정으로 정규화하여 repository 호출', () async {
      when(() => mockRepo.getByDateRange(any(), any()))
          .thenAnswer((_) async => []);

      await useCase.execute(DateTime(2024, 6, 10, 18, 0, 0));

      verify(() => mockRepo.getByDateRange(
            DateTime(2024, 6, 10),
            DateTime(2024, 6, 10),
          )).called(1);
    });
  });
}
