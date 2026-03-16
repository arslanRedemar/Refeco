import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:refeco/features/nutrition/domain/entities/consumption_log.dart';
import 'package:refeco/features/nutrition/domain/repositories/consumption_log_repository.dart';
import 'package:refeco/features/nutrition/domain/usecases/manual_log_consumption_usecase.dart';
import 'package:refeco/features/recipe/domain/entities/nutrition_info.dart';

class MockConsumptionLogRepository extends Mock
    implements ConsumptionLogRepository {}

NutritionInfo makeNutritionInfo({
  double calories = 200,
  double carbs = 30,
  double protein = 15,
  double fat = 8,
  double sodium = 300,
}) {
  return NutritionInfo(
    id: 'n-1',
    recipeId: 'r-1',
    calories: calories,
    carbohydrates: carbs,
    protein: protein,
    fat: fat,
    sodium: sodium,
  );
}

ManualLogParams makeParams({
  NutritionInfo? nutritionInfo,
  double? manualCalories,
  double servings = 1.0,
  DateTime? date,
}) {
  return ManualLogParams(
    date: date ?? DateTime(2024, 6, 10),
    mealType: 'lunch',
    recipeName: '테스트 음식',
    servings: servings,
    nutritionInfo: nutritionInfo,
    manualCalories: manualCalories,
  );
}

void main() {
  late MockConsumptionLogRepository mockRepo;
  late ManualLogConsumptionUseCase useCase;

  setUp(() {
    mockRepo = MockConsumptionLogRepository();
    useCase = ManualLogConsumptionUseCase(mockRepo);
    registerFallbackValue(ConsumptionLog(
      id: 'fallback',
      date: DateTime(2024, 6, 10),
      mealType: 'lunch',
      recipeName: '임시',
      loggedAt: DateTime.now(),
    ));
  });

  group('ManualLogConsumptionUseCase - nutritionInfo 제공 시', () {
    test('칼로리 = nutritionInfo.calories × servings', () async {
      when(() => mockRepo.insert(any())).thenAnswer((_) async {});
      final n = makeNutritionInfo(calories: 200);

      final log = await useCase.execute(makeParams(nutritionInfo: n, servings: 2.0));

      expect(log.calories, 400.0);
    });

    test('모든 영양소가 servings 배수로 계산됨', () async {
      when(() => mockRepo.insert(any())).thenAnswer((_) async {});
      final n = makeNutritionInfo(
          calories: 200, carbs: 30, protein: 15, fat: 8, sodium: 300);

      final log = await useCase.execute(makeParams(nutritionInfo: n, servings: 1.5));

      expect(log.calories, closeTo(300.0, 0.001));
      expect(log.carbohydrates, closeTo(45.0, 0.001));
      expect(log.protein, closeTo(22.5, 0.001));
      expect(log.fat, closeTo(12.0, 0.001));
      expect(log.sodium, closeTo(450.0, 0.001));
    });

    test('1인분일 때 영양소가 그대로 저장됨', () async {
      when(() => mockRepo.insert(any())).thenAnswer((_) async {});
      final n = makeNutritionInfo(calories: 500, protein: 25);

      final log = await useCase.execute(makeParams(nutritionInfo: n, servings: 1.0));

      expect(log.calories, 500.0);
      expect(log.protein, 25.0);
    });
  });

  group('ManualLogConsumptionUseCase - manualCalories만 제공 시', () {
    test('칼로리 = manualCalories × servings, 나머지 영양소 0', () async {
      when(() => mockRepo.insert(any())).thenAnswer((_) async {});

      final log = await useCase.execute(
          makeParams(manualCalories: 300, servings: 2.0));

      expect(log.calories, 600.0);
      expect(log.carbohydrates, 0.0);
      expect(log.protein, 0.0);
      expect(log.fat, 0.0);
      expect(log.sodium, 0.0);
    });

    test('0.5인분일 때 칼로리 반감', () async {
      when(() => mockRepo.insert(any())).thenAnswer((_) async {});

      final log = await useCase.execute(
          makeParams(manualCalories: 400, servings: 0.5));

      expect(log.calories, 200.0);
    });
  });

  group('ManualLogConsumptionUseCase - nutritionInfo·manualCalories 모두 없음', () {
    test('칼로리 포함 모든 영양소가 0', () async {
      when(() => mockRepo.insert(any())).thenAnswer((_) async {});

      final log = await useCase.execute(makeParams(servings: 1.0));

      expect(log.calories, 0.0);
      expect(log.protein, 0.0);
      expect(log.carbohydrates, 0.0);
    });
  });

  group('ManualLogConsumptionUseCase - 공통', () {
    test('date가 자정으로 정규화됨', () async {
      when(() => mockRepo.insert(any())).thenAnswer((_) async {});

      final log = await useCase.execute(
          makeParams(date: DateTime(2024, 6, 10, 13, 45, 0)));

      expect(log.date, DateTime(2024, 6, 10));
    });

    test('id가 UUID 형식으로 생성됨 (비어있지 않음)', () async {
      when(() => mockRepo.insert(any())).thenAnswer((_) async {});

      final log = await useCase.execute(makeParams());

      expect(log.id, isNotEmpty);
    });

    test('repository.insert 정확히 한 번 호출됨', () async {
      when(() => mockRepo.insert(any())).thenAnswer((_) async {});

      await useCase.execute(makeParams());

      verify(() => mockRepo.insert(any())).called(1);
    });

    test('repository가 예외를 던지면 그대로 전파', () async {
      when(() => mockRepo.insert(any())).thenThrow(Exception('DB 오류'));

      expect(() => useCase.execute(makeParams()), throwsException);
    });

    test('mealType과 recipeName이 그대로 저장됨', () async {
      when(() => mockRepo.insert(any())).thenAnswer((_) async {});
      final params = ManualLogParams(
        date: DateTime(2024, 6, 1),
        mealType: 'breakfast',
        recipeName: '계란 프라이',
        servings: 1.0,
      );

      final log = await useCase.execute(params);

      expect(log.mealType, 'breakfast');
      expect(log.recipeName, '계란 프라이');
    });
  });
}
