import 'package:flutter_test/flutter_test.dart';
import 'package:refeco/features/fridge/domain/entities/fridge_item.dart';
import 'package:refeco/features/health_profile/domain/entities/health_profile.dart';
import 'package:refeco/features/recipe/domain/entities/nutrition_info.dart';
import 'package:refeco/features/recipe/domain/entities/recipe.dart';
import 'package:refeco/features/recipe/domain/entities/recipe_ingredient.dart';
import 'package:refeco/features/recipe/domain/usecases/recommend_recipes.dart';

/// 레시피 추천 알고리즘 phase별 성능 측정 테스트.
///
/// flutter test test/features/recipe/benchmark/recommend_recipes_timing_test.dart -v
void main() {
  late RecommendRecipes usecase;

  setUp(() => usecase = RecommendRecipes());

  // ---------------------------------------------------------------------------
  // 단계별 타이밍 출력
  // ---------------------------------------------------------------------------

  group('단계별 소요시간 출력', () {
    test('레시피 1000개 기준 전체 단계 소요시간', () {
      final result = usecase.executeWithTiming(
        allRecipes: _buildRecipes(1000),
        fridgeItems: _buildFridgeItems(50),
        mealType: 'lunch',
        limit: 20,
      );

      _printPhases(result.phases);
      print('총 소요: ${result.totalElapsed.inMilliseconds}ms');
      print('결과 레시피 수: ${result.scores.length}');
    });

    test('프로필 있을 때 (알레르기 + 식단 + 건강 제한) 단계별 소요시간', () {
      final profile = _profile(
        allergies: ['dairy', 'gluten'],
        dietary: ['vegetarian'],
        conditions: ['anemia'],
        weightKg: 65,
        heightCm: 170,
      );
      final restrictions = [
        HealthRestriction(
          id: 'r1',
          healthProfileId: 'p1',
          nutrientKey: 'sodium',
          maxDailyValue: 2000,
          unit: 'mg',
        ),
      ];

      final result = usecase.executeWithTiming(
        allRecipes: _buildRecipes(500),
        fridgeItems: _buildFridgeItems(30),
        healthProfile: profile,
        healthRestrictions: restrictions,
        mealType: 'dinner',
        limit: 10,
      );

      _printPhases(result.phases);
      print('총 소요: ${result.totalElapsed.inMilliseconds}ms');
    });

    test('fridgeOnly 모드 단계별 소요시간', () {
      final result = usecase.executeWithTiming(
        allRecipes: _buildRecipes(500),
        fridgeItems: _buildFridgeItems(20),
        fridgeOnly: true,
        limit: 10,
      );

      _printPhases(result.phases);
    });
  });

  // ---------------------------------------------------------------------------
  // 성능 임계값 검증
  // ---------------------------------------------------------------------------

  group('성능 임계값', () {
    test('레시피 500개 기준 전체 100ms 이내 완료', () {
      final result = usecase.executeWithTiming(
        allRecipes: _buildRecipes(500),
        fridgeItems: _buildFridgeItems(30),
        mealType: 'lunch',
        limit: 20,
      );

      expect(
        result.totalElapsed.inMilliseconds,
        lessThan(100),
        reason: '500개 레시피 추천이 100ms를 초과함: '
            '${result.totalElapsed.inMilliseconds}ms',
      );
    });

    test('레시피 1000개 기준 전체 200ms 이내 완료', () {
      final result = usecase.executeWithTiming(
        allRecipes: _buildRecipes(1000),
        fridgeItems: _buildFridgeItems(50),
        limit: 20,
      );

      expect(
        result.totalElapsed.inMilliseconds,
        lessThan(200),
        reason: '1000개 레시피 추천이 200ms를 초과함: '
            '${result.totalElapsed.inMilliseconds}ms',
      );
    });

    test('스코어링 단계가 500개 기준 50ms 이내', () {
      final result = usecase.executeWithTiming(
        allRecipes: _buildRecipes(500),
        fridgeItems: _buildFridgeItems(30),
        limit: 20,
      );

      final scoring = result.phases.firstWhere((p) => p.phaseName == 'scoring');
      expect(
        scoring.elapsed.inMilliseconds,
        lessThan(50),
        reason: '스코어링이 500개 기준 50ms 초과: ${scoring.elapsed.inMilliseconds}ms',
      );
    });

    test('알레르기 필터 단계가 500개 기준 20ms 이내', () {
      final result = usecase.executeWithTiming(
        allRecipes: _buildRecipes(500),
        fridgeItems: [],
        healthProfile: _profile(allergies: ['dairy', 'gluten', 'nuts']),
        limit: 10,
      );

      final allergy = result.phases.firstWhere((p) => p.phaseName == 'allergy');
      expect(
        allergy.elapsed.inMilliseconds,
        lessThan(20),
        reason: '알레르기 필터가 500개 기준 20ms 초과: ${allergy.elapsed.inMilliseconds}ms',
      );
    });
  });

  // ---------------------------------------------------------------------------
  // 선형 확장성 검증
  // ---------------------------------------------------------------------------

  group('선형 확장성', () {
    test('100개 → 1000개 증가 시 소요시간이 50배 이내 증가', () {
      final result100 = usecase.executeWithTiming(
        allRecipes: _buildRecipes(100),
        fridgeItems: _buildFridgeItems(10),
        limit: 10,
      );
      final result1000 = usecase.executeWithTiming(
        allRecipes: _buildRecipes(1000),
        fridgeItems: _buildFridgeItems(10),
        limit: 10,
      );

      print('100개: ${result100.totalElapsed.inMicroseconds}μs');
      print('1000개: ${result1000.totalElapsed.inMicroseconds}μs');

      final ratio = result100.totalElapsed.inMicroseconds > 0
          ? result1000.totalElapsed.inMicroseconds /
              result100.totalElapsed.inMicroseconds
          : 0.0;
      print('증가 비율: ${ratio.toStringAsFixed(1)}x (O(n)이면 약 10x)');

      expect(
        result1000.totalElapsed.inMicroseconds,
        lessThan(result100.totalElapsed.inMicroseconds * 50),
        reason: '알고리즘이 비선형적으로 증가함 (${ratio.toStringAsFixed(1)}x)',
      );
    });
  });

  // ---------------------------------------------------------------------------
  // 단계 존재 여부 검증
  // ---------------------------------------------------------------------------

  group('단계 구성 검증', () {
    test('mealType 지정 시 mealType 단계가 포함됨', () {
      final result = usecase.executeWithTiming(
        allRecipes: _buildRecipes(10),
        fridgeItems: [],
        mealType: 'lunch',
      );

      expect(result.phases.any((p) => p.phaseName == 'mealType'), isTrue);
    });

    test('mealType 미지정 시 mealType 단계가 없음', () {
      final result = usecase.executeWithTiming(
        allRecipes: _buildRecipes(10),
        fridgeItems: [],
      );

      expect(result.phases.any((p) => p.phaseName == 'mealType'), isFalse);
    });

    test('프로필 없으면 allergy·dietary 단계가 없음', () {
      final result = usecase.executeWithTiming(
        allRecipes: _buildRecipes(10),
        fridgeItems: [],
      );

      expect(result.phases.any((p) => p.phaseName == 'allergy'), isFalse);
      expect(result.phases.any((p) => p.phaseName == 'dietary'), isFalse);
    });

    test('제한 없으면 restriction 단계가 없음', () {
      final result = usecase.executeWithTiming(
        allRecipes: _buildRecipes(10),
        fridgeItems: [],
      );

      expect(result.phases.any((p) => p.phaseName == 'restriction'), isFalse);
    });

    test('fridgeOnly=true이면 fridgeOnly 단계가 포함됨', () {
      final result = usecase.executeWithTiming(
        allRecipes: _buildRecipes(10),
        fridgeItems: _buildFridgeItems(5),
        fridgeOnly: true,
      );

      expect(result.phases.any((p) => p.phaseName == 'fridgeOnly'), isTrue);
    });

    test('항상 scoring·sorting 단계가 포함됨', () {
      final result = usecase.executeWithTiming(
        allRecipes: _buildRecipes(10),
        fridgeItems: [],
      );

      expect(result.phases.any((p) => p.phaseName == 'scoring'), isTrue);
      expect(result.phases.any((p) => p.phaseName == 'sorting'), isTrue);
    });

    test('각 단계의 outputCount가 다음 단계의 inputCount와 일치', () {
      final result = usecase.executeWithTiming(
        allRecipes: _buildRecipes(50),
        fridgeItems: _buildFridgeItems(10),
        healthProfile: _profile(allergies: ['dairy']),
        mealType: 'lunch',
      );

      for (var i = 0; i < result.phases.length - 1; i++) {
        final current = result.phases[i];
        final next = result.phases[i + 1];
        // scoring 단계 전까지 outputCount → inputCount 연결 검증
        // sorting은 inputCount == outputCount이므로 제외
        if (next.phaseName != 'sorting') {
          expect(
            current.outputCount,
            next.inputCount,
            reason: '${current.phaseName}의 output(${current.outputCount})이 '
                '${next.phaseName}의 input(${next.inputCount})과 불일치',
          );
        }
      }
    });
  });
}

// ── 헬퍼 ──────────────────────────────────────────────────────────────────────

void _printPhases(List<RecommendationPhaseStats> phases) {
  print('─' * 55);
  for (final p in phases) {
    final bar = '█' * (p.elapsed.inMicroseconds ~/ 100).clamp(0, 30);
    print(
      '${p.phaseName.padRight(12)} '
      '${p.inputCount.toString().padLeft(4)} → '
      '${p.outputCount.toString().padLeft(4)}  '
      '${p.elapsed.inMicroseconds.toString().padLeft(6)}μs  $bar',
    );
  }
  print('─' * 55);
}

// ── 테스트 데이터 빌더 ────────────────────────────────────────────────────────

/// [count]개의 레시피를 생성합니다.
///
/// - 인덱스 기준으로 다양한 mealType, 재료, 영양정보 변형을 포함합니다.
/// - i % 5 == 0 인 레시피는 우유(dairy) 재료를 포함합니다.
/// - i % 3 == 0 인 레시피는 breakfast 전용입니다.
List<Recipe> _buildRecipes(int count) {
  return List.generate(count, (i) {
    final hasDairy = i % 5 == 0;
    final hasMeat = i % 4 == 0;
    final mealTypes = i % 3 == 0 ? ['breakfast'] : ['lunch', 'dinner'];
    final sodiumLevel = (i % 3 == 0) ? 2500.0 : 400.0; // 일부는 고나트륨

    return Recipe(
      id: 'recipe_$i',
      name: '레시피 $i',
      category: i % 2 == 0 ? 'main' : 'side',
      mealTypes: mealTypes,
      servings: 2,
      cookingTimeMinutes: 20 + (i % 40),
      createdAt: DateTime(2024),
      ingredients: [
        RecipeIngredient(
          id: 'ri_${i}_1',
          recipeId: 'recipe_$i',
          ingredientId: 'ing_${i % 30}',
          quantity: 100,
          unit: 'g',
          ingredientName: hasDairy ? '우유' : (hasMeat ? '닭고기' : '양파'),
        ),
        RecipeIngredient(
          id: 'ri_${i}_2',
          recipeId: 'recipe_$i',
          ingredientId: 'ing_${(i + 1) % 30}',
          quantity: 50,
          unit: 'g',
          isOptional: true,
          ingredientName: '마늘',
        ),
      ],
      nutritionInfo: NutritionInfo(
        id: 'nut_$i',
        recipeId: 'recipe_$i',
        calories: 300 + (i % 300).toDouble(),
        carbohydrates: 40 + (i % 40).toDouble(),
        protein: 15 + (i % 20).toDouble(),
        fat: 8 + (i % 15).toDouble(),
        fiber: 3 + (i % 7).toDouble(),
        sodium: sodiumLevel,
        iron: 1 + (i % 6).toDouble(),
      ),
    );
  });
}

/// [count]개의 냉장고 아이템을 생성합니다.
List<FridgeItem> _buildFridgeItems(int count) {
  final now = DateTime(2024, 6, 1);
  return List.generate(
    count,
    (i) => FridgeItem(
      id: 'fi_$i',
      ingredientId: 'ing_$i',
      quantity: 200,
      unit: 'g',
      addedAt: now,
      updatedAt: now,
    ),
  );
}

/// 테스트용 HealthProfile을 생성합니다.
HealthProfile _profile({
  List<String> allergies = const [],
  List<String> dietary = const [],
  List<String> conditions = const [],
  double? weightKg,
  double? heightCm,
}) {
  return HealthProfile(
    id: 'p1',
    name: '테스터',
    age: 30,
    gender: 'male',
    weightKg: weightKg,
    heightCm: heightCm,
    activityLevel: 'moderate',
    allergies: allergies,
    dietaryPreferences: dietary,
    healthConditions: conditions,
    updatedAt: DateTime(2024),
  );
}
