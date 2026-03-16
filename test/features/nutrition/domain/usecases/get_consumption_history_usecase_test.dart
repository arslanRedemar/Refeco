import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:refeco/features/nutrition/domain/entities/consumption_log.dart';
import 'package:refeco/features/nutrition/domain/repositories/consumption_log_repository.dart';
import 'package:refeco/features/nutrition/domain/usecases/get_consumption_history_usecase.dart';

class MockConsumptionLogRepository extends Mock
    implements ConsumptionLogRepository {}

ConsumptionLog makeLog({
  required String id,
  required DateTime date,
  double calories = 0,
  double protein = 0,
  double sodium = 0,
}) {
  return ConsumptionLog(
    id: id,
    date: date,
    mealType: 'lunch',
    recipeName: '테스트',
    calories: calories,
    protein: protein,
    sodium: sodium,
    loggedAt: DateTime.now(),
  );
}

void main() {
  late MockConsumptionLogRepository mockRepo;
  late GetConsumptionHistoryUseCase useCase;

  setUp(() {
    mockRepo = MockConsumptionLogRepository();
    useCase = GetConsumptionHistoryUseCase(mockRepo);
  });

  group('GetConsumptionHistoryUseCase', () {
    test('로그가 없으면 날짜 수만큼 null 리스트 반환', () async {
      when(() => mockRepo.getByDateRange(any(), any()))
          .thenAnswer((_) async => []);

      final start = DateTime(2024, 6, 1);
      final end = DateTime(2024, 6, 3);
      final result = await useCase.execute(start, end);

      expect(result.length, 3);
      expect(result.every((r) => r == null), isTrue);
    });

    test('범위가 하루일 때 리스트 길이 1', () async {
      when(() => mockRepo.getByDateRange(any(), any()))
          .thenAnswer((_) async => []);

      final day = DateTime(2024, 6, 10);
      final result = await useCase.execute(day, day);

      expect(result.length, 1);
    });

    test('로그 있는 날짜는 NutritionReport, 없는 날짜는 null', () async {
      final d1 = DateTime(2024, 6, 1);
      final d3 = DateTime(2024, 6, 3);
      when(() => mockRepo.getByDateRange(any(), any()))
          .thenAnswer((_) async => [
                makeLog(id: 'log-1', date: d1, calories: 300),
                makeLog(id: 'log-2', date: d3, calories: 500),
              ]);

      final result =
          await useCase.execute(DateTime(2024, 6, 1), DateTime(2024, 6, 3));

      expect(result.length, 3);
      expect(result[0], isNotNull); // 6/1 - 로그 있음
      expect(result[1], isNull);   // 6/2 - 로그 없음
      expect(result[2], isNotNull); // 6/3 - 로그 있음
    });

    test('같은 날짜 여러 로그가 합산됨', () async {
      final date = DateTime(2024, 6, 5);
      when(() => mockRepo.getByDateRange(any(), any()))
          .thenAnswer((_) async => [
                makeLog(id: 'log-1', date: date, calories: 200, protein: 10),
                makeLog(id: 'log-2', date: date, calories: 300, protein: 20),
              ]);

      final result =
          await useCase.execute(DateTime(2024, 6, 5), DateTime(2024, 6, 5));

      expect(result.length, 1);
      expect(result[0]!.calories, 500.0);
      expect(result[0]!.protein, 30.0);
    });

    test('반환된 NutritionReport의 date는 해당 날짜로 설정됨', () async {
      final d1 = DateTime(2024, 6, 1);
      final d2 = DateTime(2024, 6, 2);
      when(() => mockRepo.getByDateRange(any(), any()))
          .thenAnswer((_) async => [
                makeLog(id: 'log-1', date: d1, calories: 100),
                makeLog(id: 'log-2', date: d2, calories: 200),
              ]);

      final result = await useCase.execute(d1, d2);

      expect(result[0]!.date, DateTime(2024, 6, 1));
      expect(result[1]!.date, DateTime(2024, 6, 2));
    });

    test('날짜 순서가 오름차순으로 정렬됨', () async {
      when(() => mockRepo.getByDateRange(any(), any()))
          .thenAnswer((_) async => [
                makeLog(id: 'log-1', date: DateTime(2024, 6, 3), calories: 300),
                makeLog(id: 'log-2', date: DateTime(2024, 6, 1), calories: 100),
              ]);

      final result =
          await useCase.execute(DateTime(2024, 6, 1), DateTime(2024, 6, 3));

      expect(result.length, 3);
      expect(result[0]!.date, DateTime(2024, 6, 1));
      expect(result[1], isNull); // 6/2 로그 없음
      expect(result[2]!.date, DateTime(2024, 6, 3));
    });

    test('12개 영양소 모두 합산됨', () async {
      final date = DateTime(2024, 6, 1);
      when(() => mockRepo.getByDateRange(any(), any()))
          .thenAnswer((_) async => [
                ConsumptionLog(
                  id: 'log-1',
                  date: date,
                  mealType: 'lunch',
                  recipeName: '테스트',
                  calories: 100,
                  carbohydrates: 20,
                  protein: 10,
                  fat: 5,
                  fiber: 3,
                  sugar: 8,
                  saturatedFat: 2,
                  sodium: 400,
                  potassium: 300,
                  calcium: 150,
                  iron: 5,
                  vitaminC: 30,
                  loggedAt: DateTime.now(),
                ),
              ]);

      final result = await useCase.execute(date, date);
      final report = result[0]!;

      expect(report.calories, 100.0);
      expect(report.carbohydrates, 20.0);
      expect(report.protein, 10.0);
      expect(report.fat, 5.0);
      expect(report.fiber, 3.0);
      expect(report.sugar, 8.0);
      expect(report.saturatedFat, 2.0);
      expect(report.sodium, 400.0);
      expect(report.potassium, 300.0);
      expect(report.calcium, 150.0);
      expect(report.iron, 5.0);
      expect(report.vitaminC, 30.0);
    });
  });
}
