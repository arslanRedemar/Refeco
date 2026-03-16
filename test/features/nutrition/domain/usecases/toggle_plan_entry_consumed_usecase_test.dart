import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:refeco/features/meal_plan/domain/entities/meal_plan.dart';
import 'package:refeco/features/nutrition/domain/entities/consumption_log.dart';
import 'package:refeco/features/nutrition/domain/repositories/consumption_log_repository.dart';
import 'package:refeco/features/nutrition/domain/usecases/log_consumption_from_plan_usecase.dart';
import 'package:refeco/features/nutrition/domain/usecases/toggle_plan_entry_consumed_usecase.dart';

class MockConsumptionLogRepository extends Mock
    implements ConsumptionLogRepository {}

class MockLogConsumptionFromPlanUseCase extends Mock
    implements LogConsumptionFromPlanUseCase {}

MealPlanEntry makeEntry({
  String id = 'entry-1',
  double servings = 1.0,
  double? recipeCalories = 300.0,
}) {
  return MealPlanEntry(
    id: id,
    mealPlanId: 'plan-1',
    recipeId: 'recipe-1',
    date: DateTime(2024, 6, 10),
    mealType: 'lunch',
    servings: servings,
    recipeCalories: recipeCalories,
  );
}

ConsumptionLog makeLog({String id = 'log-1', String entryId = 'entry-1'}) {
  return ConsumptionLog(
    id: id,
    date: DateTime(2024, 6, 10),
    mealType: 'lunch',
    recipeName: '테스트',
    mealPlanEntryId: entryId,
    loggedAt: DateTime.now(),
  );
}

void main() {
  late MockConsumptionLogRepository mockRepo;
  late MockLogConsumptionFromPlanUseCase mockLogFromPlan;
  late TogglePlanEntryConsumedUseCase useCase;

  setUp(() {
    mockRepo = MockConsumptionLogRepository();
    mockLogFromPlan = MockLogConsumptionFromPlanUseCase();
    useCase = TogglePlanEntryConsumedUseCase(mockRepo, mockLogFromPlan);

    registerFallbackValue(makeEntry());
    registerFallbackValue(makeLog());
  });

  group('TogglePlanEntryConsumedUseCase - 미섭취 → 섭취 (currentState=false)', () {
    test('logFromPlan.execute가 호출됨', () async {
      when(() => mockLogFromPlan.execute(
            entry: any(named: 'entry'),
            nutritionInfo: any(named: 'nutritionInfo'),
          )).thenAnswer((_) async => makeLog());

      await useCase.execute(entry: makeEntry(), currentState: false);

      verify(() => mockLogFromPlan.execute(
            entry: any(named: 'entry'),
            nutritionInfo: any(named: 'nutritionInfo'),
          )).called(1);
    });

    test('currentState=false 일 때 repository.delete는 호출 안 됨', () async {
      when(() => mockLogFromPlan.execute(
            entry: any(named: 'entry'),
            nutritionInfo: any(named: 'nutritionInfo'),
          )).thenAnswer((_) async => makeLog());

      await useCase.execute(entry: makeEntry(), currentState: false);

      verifyNever(() => mockRepo.delete(any()));
    });
  });

  group('TogglePlanEntryConsumedUseCase - 섭취 → 미섭취 (currentState=true)', () {
    test('연결된 로그를 찾아 삭제함', () async {
      final entry = makeEntry(id: 'entry-1');
      final log = makeLog(id: 'log-1', entryId: 'entry-1');
      when(() => mockRepo.getByMealPlanEntryId('entry-1'))
          .thenAnswer((_) async => log);
      when(() => mockRepo.delete('log-1')).thenAnswer((_) async {});

      await useCase.execute(entry: entry, currentState: true);

      verify(() => mockRepo.delete('log-1')).called(1);
    });

    test('연결 로그 없으면 setMealPlanEntryConsumed(false) 호출', () async {
      final entry = makeEntry(id: 'entry-2');
      when(() => mockRepo.getByMealPlanEntryId('entry-2'))
          .thenAnswer((_) async => null);
      when(() => mockRepo.setMealPlanEntryConsumed(any(), any()))
          .thenAnswer((_) async {});

      await useCase.execute(entry: entry, currentState: true);

      verify(() => mockRepo.setMealPlanEntryConsumed('entry-2', false))
          .called(1);
      verifyNever(() => mockRepo.delete(any()));
    });

    test('currentState=true 일 때 logFromPlan은 호출 안 됨', () async {
      final entry = makeEntry(id: 'entry-3');
      when(() => mockRepo.getByMealPlanEntryId('entry-3'))
          .thenAnswer((_) async => makeLog(entryId: 'entry-3'));
      when(() => mockRepo.delete(any())).thenAnswer((_) async {});

      await useCase.execute(entry: entry, currentState: true);

      verifyNever(() => mockLogFromPlan.execute(
            entry: any(named: 'entry'),
            nutritionInfo: any(named: 'nutritionInfo'),
          ));
    });
  });
}
