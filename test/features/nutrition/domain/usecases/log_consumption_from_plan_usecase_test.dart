import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:refeco/features/meal_plan/domain/entities/meal_plan.dart';
import 'package:refeco/features/nutrition/domain/entities/consumption_log.dart';
import 'package:refeco/features/nutrition/domain/repositories/consumption_log_repository.dart';
import 'package:refeco/features/nutrition/domain/usecases/log_consumption_from_plan_usecase.dart';
import 'package:refeco/features/recipe/domain/entities/nutrition_info.dart';

class MockConsumptionLogRepository extends Mock
    implements ConsumptionLogRepository {}

MealPlanEntry makeEntry({
  String id = 'entry-1',
  double servings = 1.0,
  String mealType = 'lunch',
  String? recipeName = '테스트 레시피',
}) {
  return MealPlanEntry(
    id: id,
    mealPlanId: 'plan-1',
    recipeId: 'recipe-1',
    date: DateTime(2024, 6, 10),
    mealType: mealType,
    servings: servings,
    recipeName: recipeName,
  );
}

NutritionInfo makeNutritionInfo({
  double calories = 200,
  double carbs = 30,
  double protein = 15,
  double fat = 8,
  double fiber = 2,
  double sugar = 5,
  double saturatedFat = 3,
  double sodium = 400,
  double potassium = 300,
  double calcium = 100,
  double iron = 5,
  double vitaminC = 20,
}) {
  return NutritionInfo(
    id: 'n-1',
    recipeId: 'recipe-1',
    calories: calories,
    carbohydrates: carbs,
    protein: protein,
    fat: fat,
    fiber: fiber,
    sugar: sugar,
    saturatedFat: saturatedFat,
    sodium: sodium,
    potassium: potassium,
    calcium: calcium,
    iron: iron,
    vitaminC: vitaminC,
  );
}

void main() {
  late MockConsumptionLogRepository mockRepo;
  late LogConsumptionFromPlanUseCase useCase;

  setUp(() {
    mockRepo = MockConsumptionLogRepository();
    useCase = LogConsumptionFromPlanUseCase(mockRepo);
    registerFallbackValue(ConsumptionLog(
      id: 'fallback',
      date: DateTime(2024, 6, 10),
      mealType: 'lunch',
      recipeName: '임시',
      loggedAt: DateTime.now(),
    ));
    when(() => mockRepo.insert(any())).thenAnswer((_) async {});
    when(() => mockRepo.setMealPlanEntryConsumed(any(), any()))
        .thenAnswer((_) async {});
  });

  group('LogConsumptionFromPlanUseCase - nutritionInfo 있을 때', () {
    test('1인분 칼로리 그대로 저장', () async {
      final log = await useCase.execute(
        entry: makeEntry(servings: 1.0),
        nutritionInfo: makeNutritionInfo(calories: 300),
      );

      expect(log.calories, closeTo(300.0, 0.001));
    });

    test('0.5인분 시 모든 영양소 절반', () async {
      final n = makeNutritionInfo(
        calories: 200,
        carbs: 30,
        protein: 15,
        fat: 8,
        sodium: 400,
      );

      final log = await useCase.execute(
        entry: makeEntry(servings: 0.5),
        nutritionInfo: n,
      );

      expect(log.servings, 0.5);
      expect(log.calories, closeTo(100.0, 0.001));
      expect(log.carbohydrates, closeTo(15.0, 0.001));
      expect(log.protein, closeTo(7.5, 0.001));
      expect(log.fat, closeTo(4.0, 0.001));
      expect(log.sodium, closeTo(200.0, 0.001));
    });

    test('2인분 시 모든 영양소 2배', () async {
      final n = makeNutritionInfo(calories: 100, protein: 10, carbs: 20);

      final log = await useCase.execute(
        entry: makeEntry(servings: 2.0),
        nutritionInfo: n,
      );

      expect(log.calories, closeTo(200.0, 0.001));
      expect(log.protein, closeTo(20.0, 0.001));
      expect(log.carbohydrates, closeTo(40.0, 0.001));
    });

    test('12개 영양소 모두 servings 배수로 계산됨', () async {
      final n = makeNutritionInfo(
        calories: 100,
        carbs: 20,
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
      );

      final log = await useCase.execute(
        entry: makeEntry(servings: 1.5),
        nutritionInfo: n,
      );

      expect(log.calories, closeTo(150.0, 0.001));
      expect(log.carbohydrates, closeTo(30.0, 0.001));
      expect(log.protein, closeTo(15.0, 0.001));
      expect(log.fat, closeTo(7.5, 0.001));
      expect(log.fiber, closeTo(4.5, 0.001));
      expect(log.sugar, closeTo(12.0, 0.001));
      expect(log.saturatedFat, closeTo(3.0, 0.001));
      expect(log.sodium, closeTo(600.0, 0.001));
      expect(log.potassium, closeTo(450.0, 0.001));
      expect(log.calcium, closeTo(225.0, 0.001));
      expect(log.iron, closeTo(7.5, 0.001));
      expect(log.vitaminC, closeTo(45.0, 0.001));
    });
  });

  group('LogConsumptionFromPlanUseCase - nutritionInfo 없을 때', () {
    test('모든 영양소 0', () async {
      final log = await useCase.execute(
        entry: makeEntry(servings: 2.0),
        nutritionInfo: null,
      );

      expect(log.calories, 0.0);
      expect(log.protein, 0.0);
      expect(log.carbohydrates, 0.0);
      expect(log.fat, 0.0);
      expect(log.sodium, 0.0);
    });
  });

  group('LogConsumptionFromPlanUseCase - 공통', () {
    test('mealPlanEntryId가 entry.id로 설정됨', () async {
      final log = await useCase.execute(
        entry: makeEntry(id: 'entry-abc'),
      );

      expect(log.mealPlanEntryId, 'entry-abc');
    });

    test('mealType이 entry.mealType으로 설정됨', () async {
      final log = await useCase.execute(
        entry: makeEntry(mealType: 'breakfast'),
      );

      expect(log.mealType, 'breakfast');
    });

    test('date가 자정으로 정규화됨', () async {
      final entry = MealPlanEntry(
        id: 'e-1',
        mealPlanId: 'plan-1',
        recipeId: 'r-1',
        date: DateTime(2024, 6, 10, 13, 30, 0),
        mealType: 'lunch',
      );

      final log = await useCase.execute(entry: entry);

      expect(log.date, DateTime(2024, 6, 10));
    });

    test('id가 비어있지 않음 (UUID)', () async {
      final log = await useCase.execute(entry: makeEntry());

      expect(log.id, isNotEmpty);
    });

    test('repository.insert 정확히 한 번 호출됨', () async {
      await useCase.execute(entry: makeEntry());

      verify(() => mockRepo.insert(any())).called(1);
    });

    test('setMealPlanEntryConsumed(entry.id, true) 호출됨', () async {
      await useCase.execute(entry: makeEntry(id: 'entry-xyz'));

      verify(() => mockRepo.setMealPlanEntryConsumed('entry-xyz', true))
          .called(1);
    });

    test('recipeName이 없으면 recipeId를 사용', () async {
      final entry = MealPlanEntry(
        id: 'e-1',
        mealPlanId: 'plan-1',
        recipeId: 'recipe-fallback',
        date: DateTime(2024, 6, 10),
        mealType: 'lunch',
        recipeName: null,
      );

      final log = await useCase.execute(entry: entry);

      expect(log.recipeName, 'recipe-fallback');
    });

    test('repository.insert 예외 시 그대로 전파', () async {
      when(() => mockRepo.insert(any())).thenThrow(Exception('DB 오류'));

      expect(
        () => useCase.execute(entry: makeEntry()),
        throwsException,
      );
    });
  });
}
