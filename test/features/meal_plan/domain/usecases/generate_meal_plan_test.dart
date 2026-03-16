import 'package:flutter_test/flutter_test.dart';
import 'package:refeco/features/fridge/domain/entities/fridge_item.dart';
import 'package:refeco/features/meal_plan/domain/usecases/generate_meal_plan.dart';
import 'package:refeco/features/recipe/domain/entities/recipe.dart';
import 'package:refeco/features/recipe/domain/entities/recipe_ingredient.dart';

void main() {
  late GenerateMealPlan useCase;

  final now = DateTime(2024, 6, 3); // 월요일

  Recipe makeRecipe({
    required String id,
    required String name,
    String mealType = 'lunch',
    List<String> tags = const [],
    List<RecipeIngredient> ingredients = const [],
  }) {
    return Recipe(
      id: id,
      name: name,
      category: '한식',
      mealTypes: [mealType],
      tags: tags,
      createdAt: now,
      ingredients: ingredients,
    );
  }

  RecipeIngredient makeIngredient(String ingredientId) {
    return RecipeIngredient(
      id: 'ri-$ingredientId',
      recipeId: 'dummy',
      ingredientId: ingredientId,
      quantity: 100,
      unit: 'g',
    );
  }

  FridgeItem makeFridgeItem(String ingredientId,
      {DateTime? expirationDate}) {
    return FridgeItem(
      id: 'fi-$ingredientId',
      ingredientId: ingredientId,
      quantity: 1.0,
      unit: 'g',
      expirationDate: expirationDate,
      addedAt: now,
      updatedAt: now,
    );
  }

  GenerateMealPlanParams makeParams({
    required DateTime startDate,
    required DateTime endDate,
    required List<String> mealTypes,
    required List<Recipe> allRecipes,
    List<FridgeItem> fridgeItems = const [],
    PlanGenerationMode mode = PlanGenerationMode.balanced,
    Set<String> expiringIngredientIds = const {},
    Map<String, double> recipeCostsMap = const {},
    List<String> requiredTags = const [],
  }) {
    return GenerateMealPlanParams(
      planId: 'plan-1',
      planName: '테스트 플랜',
      startDate: startDate,
      endDate: endDate,
      mealTypes: mealTypes,
      allRecipes: allRecipes,
      fridgeItems: fridgeItems,
      mode: mode,
      expiringIngredientIds: expiringIngredientIds,
      recipeCostsMap: recipeCostsMap,
      requiredTags: requiredTags,
    );
  }

  setUp(() {
    useCase = GenerateMealPlan();
  });

  group('GenerateMealPlan - 기본 동작', () {
    test('1일 1끼니 플랜 생성 시 엔트리 1개', () {
      final recipes = [
        makeRecipe(id: 'r-1', name: '점심레시피', mealType: 'lunch')
      ];

      final plan = useCase.execute(makeParams(
        startDate: now,
        endDate: now,
        mealTypes: ['lunch'],
        allRecipes: recipes,
      ));

      expect(plan.entries.length, 1);
      expect(plan.entries.first.mealType, 'lunch');
      expect(plan.entries.first.date.day, now.day);
    });

    test('3일 3끼니 플랜 생성 시 최대 9개 엔트리', () {
      final recipes = [
        makeRecipe(id: 'r-b', name: '아침', mealType: 'breakfast'),
        makeRecipe(id: 'r-l', name: '점심', mealType: 'lunch'),
        makeRecipe(id: 'r-d', name: '저녁', mealType: 'dinner'),
      ];
      final end = now.add(const Duration(days: 2));

      final plan = useCase.execute(GenerateMealPlanParams(
        planId: 'plan-1',
        planName: '테스트 플랜',
        startDate: now,
        endDate: end,
        mealTypes: ['breakfast', 'lunch', 'dinner'],
        allRecipes: recipes,
        fridgeItems: const [],
        mode: PlanGenerationMode.balanced,
        sideCount: 0, // 주요리만 테스트
      ));

      expect(plan.entries.length, 9);
    });

    test('레시피가 없으면 엔트리 없음', () {
      final plan = useCase.execute(makeParams(
        startDate: now,
        endDate: now,
        mealTypes: ['lunch'],
        allRecipes: [],
      ));

      expect(plan.entries, isEmpty);
    });

    test('생성된 플랜의 기본 필드 확인', () {
      final recipes = [
        makeRecipe(id: 'r-1', name: '점심', mealType: 'lunch')
      ];

      final plan = useCase.execute(makeParams(
        startDate: now,
        endDate: now,
        mealTypes: ['lunch'],
        allRecipes: recipes,
      ));

      expect(plan.id, 'plan-1');
      expect(plan.name, '테스트 플랜');
      expect(plan.startDate, now);
      expect(plan.endDate, now);
      expect(plan.isActive, isTrue);
    });

    test('mealType에 맞는 레시피만 배정', () {
      final recipes = [
        makeRecipe(id: 'r-b', name: '아침', mealType: 'breakfast'),
        makeRecipe(id: 'r-l', name: '점심', mealType: 'lunch'),
      ];

      final plan = useCase.execute(makeParams(
        startDate: now,
        endDate: now,
        mealTypes: ['breakfast', 'lunch'],
        allRecipes: recipes,
      ));

      final mealTypes = plan.entries.map((e) => e.mealType).toList();
      expect(mealTypes, containsAll(['breakfast', 'lunch']));
    });

    test('다양성: 7일 이상 플랜에서 레시피 중복 최소화', () {
      final recipes = List.generate(
        5,
        (i) => makeRecipe(id: 'r-$i', name: '레시피$i', mealType: 'lunch'),
      );
      final end = now.add(const Duration(days: 6));

      final plan = useCase.execute(GenerateMealPlanParams(
        planId: 'plan-1',
        planName: '테스트 플랜',
        startDate: now,
        endDate: end,
        mealTypes: ['lunch'],
        allRecipes: recipes,
        fridgeItems: const [],
        mode: PlanGenerationMode.balanced,
        sideCount: 0, // 주요리만 테스트
      ));

      expect(plan.entries.length, 7);

      final usedRecipeIds = plan.entries.map((e) => e.recipeId).toSet();
      expect(usedRecipeIds.length, greaterThan(1));
    });

    test('엔트리에 recipeName이 채워짐', () {
      final recipes = [
        makeRecipe(id: 'r-1', name: '맛있는점심', mealType: 'lunch')
      ];

      final plan = useCase.execute(makeParams(
        startDate: now,
        endDate: now,
        mealTypes: ['lunch'],
        allRecipes: recipes,
      ));

      expect(plan.entries.first.recipeName, '맛있는점심');
    });

    test('당일 교차 끼니 중복 방지: 같은 날 다른 끼니에 동일 레시피 미배정', () {
      // 레시피를 충분히 제공하여 중복 방지 로직이 작동하는지 검증
      final recipes = List.generate(
        6,
        (i) => Recipe(
          id: 'r-$i',
          name: '레시피$i',
          category: '한식',
          mealTypes: ['breakfast', 'lunch', 'dinner'],
          createdAt: now,
        ),
      );

      final plan = useCase.execute(makeParams(
        startDate: now,
        endDate: now,
        mealTypes: ['breakfast', 'lunch', 'dinner'],
        allRecipes: recipes,
      ));

      final mainEntries =
          plan.entries.where((e) => e.dishRole == 'main').toList();
      final usedIds = mainEntries.map((e) => e.recipeId).toList();

      // 3개 끼니 중 중복 없음 (레시피가 충분할 때)
      expect(usedIds.toSet().length, mainEntries.length);
    });
  });

  group('GenerateMealPlan - requiredTags 필터', () {
    test('requiredTags 지정 시 해당 태그 없는 레시피 제외', () {
      final vegetarianRecipe = makeRecipe(
        id: 'r-veg',
        name: '채식 레시피',
        mealType: 'lunch',
        tags: ['채식', '저칼로리'],
      );
      final normalRecipe = makeRecipe(
        id: 'r-normal',
        name: '일반 레시피',
        mealType: 'lunch',
        tags: [],
      );

      final plan = useCase.execute(makeParams(
        startDate: now,
        endDate: now,
        mealTypes: ['lunch'],
        allRecipes: [vegetarianRecipe, normalRecipe],
        requiredTags: ['채식'],
      ));

      // 채식 태그를 가진 레시피만 선택되어야 함
      expect(plan.entries, isNotEmpty);
      for (final entry in plan.entries.where((e) => e.dishRole == 'main')) {
        expect(entry.recipeId, 'r-veg');
      }
    });

    test('requiredTags 여러 개 지정 시 모두 포함하는 레시피만 선택', () {
      final multiTagRecipe = makeRecipe(
        id: 'r-multi',
        name: '다중태그',
        mealType: 'lunch',
        tags: ['채식', '할랄', '저염식'],
      );
      final singleTagRecipe = makeRecipe(
        id: 'r-single',
        name: '단일태그',
        mealType: 'lunch',
        tags: ['채식'],
      );

      final plan = useCase.execute(makeParams(
        startDate: now,
        endDate: now,
        mealTypes: ['lunch'],
        allRecipes: [multiTagRecipe, singleTagRecipe],
        requiredTags: ['채식', '할랄'],
      ));

      expect(plan.entries, isNotEmpty);
      for (final entry in plan.entries.where((e) => e.dishRole == 'main')) {
        expect(entry.recipeId, 'r-multi');
      }
    });

    test('requiredTags가 비어있으면 모든 레시피 후보', () {
      final recipes = [
        makeRecipe(id: 'r-1', name: '레시피1', mealType: 'lunch', tags: []),
        makeRecipe(id: 'r-2', name: '레시피2', mealType: 'lunch', tags: ['채식']),
      ];

      final plan = useCase.execute(makeParams(
        startDate: now,
        endDate: now,
        mealTypes: ['lunch'],
        allRecipes: recipes,
        requiredTags: [],
      ));

      expect(plan.entries, isNotEmpty);
    });

    test('requiredTags에 해당하는 레시피가 없으면 엔트리 없음', () {
      final recipes = [
        makeRecipe(id: 'r-1', name: '일반', mealType: 'lunch', tags: []),
      ];

      final plan = useCase.execute(makeParams(
        startDate: now,
        endDate: now,
        mealTypes: ['lunch'],
        allRecipes: recipes,
        requiredTags: ['비건'],
      ));

      final mainEntries =
          plan.entries.where((e) => e.dishRole == 'main').toList();
      expect(mainEntries, isEmpty);
    });
  });

  group('GenerateMealPlan - expiringFirst 모드', () {
    test('만료 임박 재료를 사용하는 레시피가 우선 선택됨', () {
      const expiringIngId = 'ing-expiring';
      const normalIngId = 'ing-normal';

      // 만료 임박 재료를 쓰는 레시피 vs 일반 재료
      // 냉장고 아이템 없이 설정 → 두 레시피 기본 matchingScore=0.0
      // expiringFirst 모드에서 expiringRecipe만 +0.3 부스트 → expiringRecipe 압도적 우세
      final expiringRecipe = makeRecipe(
        id: 'r-expiring',
        name: '만료임박레시피',
        mealType: 'lunch',
        ingredients: [makeIngredient(expiringIngId)],
      );
      final normalRecipe = makeRecipe(
        id: 'r-normal',
        name: '일반레시피',
        mealType: 'lunch',
        ingredients: [makeIngredient(normalIngId)],
      );

      // 여러 번 실행하여 만료 임박 레시피가 더 자주 선택되는지 확인
      // 부스트 0.3 vs 노이즈 ±0.18: P(expiring wins) ≈ 99%
      int expiringCount = 0;
      for (int trial = 0; trial < 10; trial++) {
        final plan = useCase.execute(makeParams(
          startDate: now,
          endDate: now,
          mealTypes: ['lunch'],
          allRecipes: [expiringRecipe, normalRecipe],
          fridgeItems: const [], // 냉장고 비어있음 → 두 레시피 동일 기본 점수
          mode: PlanGenerationMode.expiringFirst,
          expiringIngredientIds: {expiringIngId},
        ));

        final mainEntry =
            plan.entries.firstWhere((e) => e.dishRole == 'main');
        if (mainEntry.recipeId == 'r-expiring') expiringCount++;
      }

      // 10회 중 최소 8회는 만료 임박 레시피 선택
      expect(expiringCount, greaterThanOrEqualTo(8));
    });

    test('expiringFirst 모드에서 expiringIngredientIds가 비어도 정상 동작', () {
      final recipes = [
        makeRecipe(id: 'r-1', name: '레시피', mealType: 'lunch'),
      ];

      final plan = useCase.execute(makeParams(
        startDate: now,
        endDate: now,
        mealTypes: ['lunch'],
        allRecipes: recipes,
        mode: PlanGenerationMode.expiringFirst,
        expiringIngredientIds: const {},
      ));

      expect(plan.entries, isNotEmpty);
    });
  });

  group('GenerateMealPlan - budgetFirst 모드', () {
    test('비용이 낮은 레시피가 우선 선택됨', () {
      final cheapRecipe =
          makeRecipe(id: 'r-cheap', name: '저렴한 레시피', mealType: 'lunch');
      final expensiveRecipe =
          makeRecipe(id: 'r-exp', name: '비싼 레시피', mealType: 'lunch');

      const recipeCosts = {
        'r-cheap': 500.0,
        'r-exp': 10000.0,
      };

      int cheapCount = 0;
      for (int trial = 0; trial < 10; trial++) {
        final plan = useCase.execute(makeParams(
          startDate: now,
          endDate: now,
          mealTypes: ['lunch'],
          allRecipes: [cheapRecipe, expensiveRecipe],
          mode: PlanGenerationMode.budgetFirst,
          recipeCostsMap: recipeCosts,
        ));

        final mainEntry =
            plan.entries.firstWhere((e) => e.dishRole == 'main');
        if (mainEntry.recipeId == 'r-cheap') cheapCount++;
      }

      // 10회 중 최소 7회는 저렴한 레시피 선택 (가격 차 9500원 > 100원 임계값)
      expect(cheapCount, greaterThanOrEqualTo(7));
    });

    test('budgetFirst 모드에서 recipeCostsMap이 비어도 정상 동작', () {
      final recipes = [
        makeRecipe(id: 'r-1', name: '레시피', mealType: 'lunch'),
      ];

      final plan = useCase.execute(makeParams(
        startDate: now,
        endDate: now,
        mealTypes: ['lunch'],
        allRecipes: recipes,
        mode: PlanGenerationMode.budgetFirst,
        recipeCostsMap: const {},
      ));

      expect(plan.entries, isNotEmpty);
    });
  });

  group('GenerateMealPlan - fridgeMaximize 모드', () {
    test('fridgeMaximize 모드는 냉장고 재료 있는 레시피만 반환', () {
      const fridgeIngId = 'ing-fridge';
      const noFridgeIngId = 'ing-no-fridge';

      final fridgeRecipe = makeRecipe(
        id: 'r-fridge',
        name: '냉장고재료레시피',
        mealType: 'lunch',
        ingredients: [makeIngredient(fridgeIngId)],
      );
      final noFridgeRecipe = makeRecipe(
        id: 'r-no-fridge',
        name: '재료없음레시피',
        mealType: 'lunch',
        ingredients: [makeIngredient(noFridgeIngId)],
      );

      final fridgeItems = [makeFridgeItem(fridgeIngId)];

      final plan = useCase.execute(makeParams(
        startDate: now,
        endDate: now,
        mealTypes: ['lunch'],
        allRecipes: [fridgeRecipe, noFridgeRecipe],
        fridgeItems: fridgeItems,
        mode: PlanGenerationMode.fridgeMaximize,
      ));

      final mainEntries =
          plan.entries.where((e) => e.dishRole == 'main').toList();
      if (mainEntries.isNotEmpty) {
        // 냉장고 재료 레시피가 선택되어야 함
        expect(mainEntries.first.recipeId, 'r-fridge');
      }
    });
  });
}
