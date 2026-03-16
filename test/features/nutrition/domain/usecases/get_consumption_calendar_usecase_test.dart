import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:refeco/features/nutrition/domain/entities/consumption_log.dart';
import 'package:refeco/features/nutrition/domain/repositories/consumption_log_repository.dart';
import 'package:refeco/features/nutrition/domain/usecases/get_consumption_calendar_usecase.dart';

class MockConsumptionLogRepository extends Mock
    implements ConsumptionLogRepository {}

ConsumptionLog makeLog({
  required DateTime date,
  required double calories,
  String id = 'log-1',
}) {
  return ConsumptionLog(
    id: id,
    date: date,
    mealType: 'lunch',
    recipeName: '테스트',
    calories: calories,
    loggedAt: DateTime.now(),
  );
}

void main() {
  late MockConsumptionLogRepository mockRepo;
  late GetConsumptionCalendarUseCase useCase;

  setUp(() {
    mockRepo = MockConsumptionLogRepository();
    useCase = GetConsumptionCalendarUseCase(mockRepo);
    registerFallbackValue(DateTime(2024, 1, 1));
  });

  group('GetConsumptionCalendarUseCase', () {
    test('로그 없으면 빈 맵 반환', () async {
      when(() => mockRepo.getByDateRange(any(), any()))
          .thenAnswer((_) async => []);

      final result = await useCase.execute(2024, 6);

      expect(result, isEmpty);
    });

    test('단일 날짜 로그의 칼로리가 맵에 반영됨', () async {
      final date = DateTime(2024, 6, 10);
      when(() => mockRepo.getByDateRange(any(), any()))
          .thenAnswer((_) async => [makeLog(date: date, calories: 500)]);

      final result = await useCase.execute(2024, 6);

      expect(result[DateTime(2024, 6, 10)], 500.0);
    });

    test('같은 날짜 여러 로그의 칼로리가 합산됨', () async {
      final date = DateTime(2024, 6, 15);
      when(() => mockRepo.getByDateRange(any(), any()))
          .thenAnswer((_) async => [
                makeLog(date: date, calories: 300, id: 'log-1'),
                makeLog(date: date, calories: 200, id: 'log-2'),
              ]);

      final result = await useCase.execute(2024, 6);

      expect(result[DateTime(2024, 6, 15)], 500.0);
    });

    test('서로 다른 날짜의 칼로리가 독립적으로 집계됨', () async {
      final d1 = DateTime(2024, 6, 1);
      final d2 = DateTime(2024, 6, 20);
      when(() => mockRepo.getByDateRange(any(), any()))
          .thenAnswer((_) async => [
                makeLog(date: d1, calories: 400, id: 'log-1'),
                makeLog(date: d2, calories: 700, id: 'log-2'),
              ]);

      final result = await useCase.execute(2024, 6);

      expect(result[DateTime(2024, 6, 1)], 400.0);
      expect(result[DateTime(2024, 6, 20)], 700.0);
      expect(result.length, 2);
    });

    test('날짜 키가 자정으로 정규화됨 (시분초 무시)', () async {
      // 시각 정보가 있는 날짜도 날짜만으로 그룹화되어야 함
      final dateWithTime = DateTime(2024, 6, 5, 13, 30, 0);
      when(() => mockRepo.getByDateRange(any(), any()))
          .thenAnswer((_) async => [makeLog(date: dateWithTime, calories: 350)]);

      final result = await useCase.execute(2024, 6);

      expect(result.containsKey(DateTime(2024, 6, 5)), isTrue);
      expect(result[DateTime(2024, 6, 5)], 350.0);
    });

    test('월의 올바른 날짜 범위로 repository 호출됨', () async {
      when(() => mockRepo.getByDateRange(any(), any()))
          .thenAnswer((_) async => []);

      await useCase.execute(2024, 6);

      verify(() => mockRepo.getByDateRange(
            DateTime(2024, 6, 1),
            DateTime(2024, 6, 30), // 6월의 마지막 날
          )).called(1);
    });

    test('12월 호출 시 다음 해 1월 0일(=12월 31일)로 올바르게 계산', () async {
      when(() => mockRepo.getByDateRange(any(), any()))
          .thenAnswer((_) async => []);

      await useCase.execute(2024, 12);

      verify(() => mockRepo.getByDateRange(
            DateTime(2024, 12, 1),
            DateTime(2024, 12, 31),
          )).called(1);
    });
  });
}
