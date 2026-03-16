import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:refeco/features/nutrition/domain/entities/consumption_log.dart';
import 'package:refeco/features/nutrition/domain/repositories/consumption_log_repository.dart';
import 'package:refeco/features/nutrition/domain/usecases/update_consumption_log_usecase.dart';

class MockConsumptionLogRepository extends Mock
    implements ConsumptionLogRepository {}

ConsumptionLog makeLog({
  String id = 'log-1',
  double servings = 1.0,
  double calories = 200.0,
  double protein = 20.0,
  double carbs = 40.0,
  double fat = 10.0,
  double sodium = 500.0,
}) {
  return ConsumptionLog(
    id: id,
    date: DateTime(2024, 6, 10),
    mealType: 'lunch',
    recipeName: '테스트',
    servings: servings,
    calories: calories,
    protein: protein,
    carbohydrates: carbs,
    fat: fat,
    sodium: sodium,
    loggedAt: DateTime.now(),
  );
}

void main() {
  late MockConsumptionLogRepository mockRepo;
  late UpdateConsumptionLogUseCase useCase;

  setUp(() {
    mockRepo = MockConsumptionLogRepository();
    useCase = UpdateConsumptionLogUseCase(mockRepo);
    registerFallbackValue(makeLog());
  });

  group('UpdateConsumptionLogUseCase', () {
    test('newServings ≤ 0이면 repository.update 호출 안 함', () async {
      final log = makeLog(servings: 1.0, calories: 200);

      await useCase.execute(log, 0.0);
      await useCase.execute(log, -1.0);

      verifyNever(() => mockRepo.update(any()));
    });

    test('인분 2배 증가 시 모든 영양소 2배', () async {
      when(() => mockRepo.update(any())).thenAnswer((_) async {});
      final log =
          makeLog(servings: 1.0, calories: 200, protein: 20, carbs: 40, fat: 10);

      await useCase.execute(log, 2.0);

      final captured =
          verify(() => mockRepo.update(captureAny())).captured.single
              as ConsumptionLog;
      expect(captured.servings, 2.0);
      expect(captured.calories, closeTo(400.0, 0.001));
      expect(captured.protein, closeTo(40.0, 0.001));
      expect(captured.carbohydrates, closeTo(80.0, 0.001));
      expect(captured.fat, closeTo(20.0, 0.001));
    });

    test('인분 반감 시 모든 영양소 절반', () async {
      when(() => mockRepo.update(any())).thenAnswer((_) async {});
      final log = makeLog(servings: 2.0, calories: 400, protein: 40);

      await useCase.execute(log, 1.0);

      final captured =
          verify(() => mockRepo.update(captureAny())).captured.single
              as ConsumptionLog;
      expect(captured.calories, closeTo(200.0, 0.001));
      expect(captured.protein, closeTo(20.0, 0.001));
    });

    test('0.5인분으로 변경 시 영양소 절반', () async {
      when(() => mockRepo.update(any())).thenAnswer((_) async {});
      final log = makeLog(servings: 1.0, calories: 300, sodium: 600);

      await useCase.execute(log, 0.5);

      final captured =
          verify(() => mockRepo.update(captureAny())).captured.single
              as ConsumptionLog;
      expect(captured.servings, 0.5);
      expect(captured.calories, closeTo(150.0, 0.001));
      expect(captured.sodium, closeTo(300.0, 0.001));
    });

    test('기존 servings가 0이면 newServings를 그대로 factor로 사용', () async {
      when(() => mockRepo.update(any())).thenAnswer((_) async {});
      final log = makeLog(servings: 0.0, calories: 200);

      await useCase.execute(log, 2.0);

      final captured =
          verify(() => mockRepo.update(captureAny())).captured.single
              as ConsumptionLog;
      // factor = newServings (2.0), calories = 200 * 2.0 = 400
      expect(captured.calories, closeTo(400.0, 0.001));
    });

    test('같은 인분으로 업데이트해도 호출됨 (identity 업데이트)', () async {
      when(() => mockRepo.update(any())).thenAnswer((_) async {});
      final log = makeLog(servings: 1.0, calories: 200);

      await useCase.execute(log, 1.0);

      verify(() => mockRepo.update(any())).called(1);
    });

    test('repository.update 정확히 한 번 호출됨', () async {
      when(() => mockRepo.update(any())).thenAnswer((_) async {});

      await useCase.execute(makeLog(), 2.0);

      verify(() => mockRepo.update(any())).called(1);
    });

    test('repository가 예외를 던지면 그대로 전파', () async {
      when(() => mockRepo.update(any())).thenThrow(Exception('DB 오류'));

      expect(() => useCase.execute(makeLog(), 2.0), throwsException);
    });
  });
}
