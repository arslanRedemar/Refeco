import 'package:flutter_test/flutter_test.dart';
import 'package:refeco/features/budget/domain/entities/budget_entities.dart';
import 'package:refeco/features/budget/presentation/providers/budget_providers.dart';
import 'package:refeco/features/shopping_list/domain/entities/shopping_item.dart';

// ---------------------------------------------------------------------------
// budgetNormalizeUnit 단위 정규화 테스트
// ---------------------------------------------------------------------------

void main() {
  group('budgetNormalizeUnit', () {
    test('괄호 수식어 제거', () {
      expect(budgetNormalizeUnit('개 (큰것)'), '개');
      expect(budgetNormalizeUnit('큰술 (보다적게)'), '큰술');
    });

    test('큰술 동의어 정규화', () {
      expect(budgetNormalizeUnit('T'), '큰술');
      expect(budgetNormalizeUnit('Tbsp'), '큰술');
      expect(budgetNormalizeUnit('tbsp'), '큰술');
      expect(budgetNormalizeUnit('Ts'), '큰술');
      expect(budgetNormalizeUnit('숟가락'), '큰술');
      expect(budgetNormalizeUnit('스푼'), '큰술');
      expect(budgetNormalizeUnit('숟갈'), '큰술');
    });

    test('작은술 동의어 정규화', () {
      expect(budgetNormalizeUnit('t'), '작은술');
      expect(budgetNormalizeUnit('tsp'), '작은술');
      expect(budgetNormalizeUnit('티스푼'), '작은술');
    });

    test('ea/pc 계열 → 개', () {
      expect(budgetNormalizeUnit('ea'), '개');
      expect(budgetNormalizeUnit('pc'), '개');
      expect(budgetNormalizeUnit('pcs'), '개');
    });

    test('컵 동의어 정규화', () {
      expect(budgetNormalizeUnit('cup'), '컵');
      expect(budgetNormalizeUnit('cups'), '컵');
    });

    test('봉 → 봉지', () {
      expect(budgetNormalizeUnit('봉'), '봉지');
    });

    test('이미 표준 단위는 그대로', () {
      expect(budgetNormalizeUnit('g'), 'g');
      expect(budgetNormalizeUnit('ml'), 'ml');
      expect(budgetNormalizeUnit('큰술'), '큰술');
      expect(budgetNormalizeUnit('개'), '개');
      expect(budgetNormalizeUnit('봉지'), '봉지');
    });

    test('앞뒤 공백 처리', () {
      expect(budgetNormalizeUnit('  g  '), 'g');
      expect(budgetNormalizeUnit('  큰술  '), '큰술');
    });
  });

  // ---------------------------------------------------------------------------
  // budgetToGrams 그램 환산 테스트
  // ---------------------------------------------------------------------------

  group('budgetToGrams', () {
    const empty = <String, double>{};

    test('g / ml은 그대로 반환', () {
      expect(budgetToGrams(100, 'g', empty), 100.0);
      expect(budgetToGrams(200, 'ml', empty), 200.0);
    });

    test('고정 조리 계량 단위', () {
      expect(budgetToGrams(1, '큰술', empty), 15.0);
      expect(budgetToGrams(2, '큰술', empty), 30.0);
      expect(budgetToGrams(1, '작은술', empty), 5.0);
      expect(budgetToGrams(1, '컵', empty), 200.0);
      expect(budgetToGrams(1, '공기', empty), 200.0);
      expect(budgetToGrams(1, '꼬집', empty), 0.3);
      expect(budgetToGrams(1, '잔', empty), 100.0);
      expect(budgetToGrams(1, 'kg', empty), 1000.0);
    });

    test('동의어 단위도 고정값 반환', () {
      expect(budgetToGrams(1, 'T', empty), 15.0);      // T → 큰술
      expect(budgetToGrams(1, 'Tbsp', empty), 15.0);
      expect(budgetToGrams(1, '숟가락', empty), 15.0);
      expect(budgetToGrams(1, 'tsp', empty), 5.0);     // tsp → 작은술
      expect(budgetToGrams(1, 'cup', empty), 200.0);
    });

    test('gramsPerUnit 맵 조회 — 정규화 단위', () {
      final gpu = <String, double>{'개': 150.0};
      expect(budgetToGrams(2, '개', gpu), 300.0);
    });

    test('gramsPerUnit 맵 조회 — 원본 단위 폴백 (마리 예시)', () {
      // '마리'는 normalize에서 변환되지 않으므로 norm == raw; gpu에 '마리'가 있으면 반환
      final gpu = <String, double>{'마리': 200.0};
      expect(budgetToGrams(3, '마리', gpu), 600.0);
    });

    test('정적 폴백 단위 (줌, 단, 봉지 등)', () {
      expect(budgetToGrams(1, '줌', empty), 50.0);
      expect(budgetToGrams(1, '단', empty), 150.0);
      expect(budgetToGrams(1, '봉지', empty), 150.0);
      expect(budgetToGrams(1, '팩', empty), 200.0);
      expect(budgetToGrams(1, '캔', empty), 150.0);
      expect(budgetToGrams(1, '장', empty), 20.0);
      expect(budgetToGrams(1, '포기', empty), 300.0);
      expect(budgetToGrams(1, '모', empty), 300.0);
    });

    test('극소량 표현은 2g 이상', () {
      expect(budgetToGrams(0, '약간', empty), 2.0);
      expect(budgetToGrams(0, '소량', empty), 2.0);
      expect(budgetToGrams(1, '조금', empty), 2.0);
    });

    test('알 수 없는 단위는 null 반환', () {
      expect(budgetToGrams(1, '??알수없는단위??', empty), isNull);
    });
  });

  // ---------------------------------------------------------------------------
  // calculateIngredientCost 비용 계산 테스트
  // ---------------------------------------------------------------------------

  group('calculateIngredientCost', () {
    IngredientPrice price({
      String unit = 'g',
      double unitSize = 100,
      double pricePerUnit = 1000,
    }) =>
        IngredientPrice(
          ingredientName: '테스트재료',
          unit: unit,
          unitSize: unitSize,
          pricePerUnit: pricePerUnit,
        );

    test('단위 동일 — 직접 계산', () {
      // 200g 필요, 100g당 1000원 → 2000원
      final cost = calculateIngredientCost(
        quantity: 200,
        recipeUnit: 'g',
        price: price(unit: 'g', unitSize: 100, pricePerUnit: 1000),
        gramsPerUnit: {},
      );
      expect(cost, closeTo(2000, 0.01));
    });

    test('단위 동일 — 개 단위', () {
      // 3개 필요, 1개당 500원 → 1500원
      final cost = calculateIngredientCost(
        quantity: 3,
        recipeUnit: '개',
        price: price(unit: '개', unitSize: 1, pricePerUnit: 500),
        gramsPerUnit: {},
      );
      expect(cost, closeTo(1500, 0.01));
    });

    test('단위 변환 필요 — 큰술(g) vs g(price)', () {
      // 2큰술 = 30g, 100g당 2000원 → 600원
      final cost = calculateIngredientCost(
        quantity: 2,
        recipeUnit: '큰술',
        price: price(unit: 'g', unitSize: 100, pricePerUnit: 2000),
        gramsPerUnit: {},
      );
      expect(cost, closeTo(600, 0.01));
    });

    test('단위 변환 필요 — gramsPerUnit 맵 사용 (장 단위)', () {
      // 레시피: 3장, 가격: 100g당 1000원, 1장=18g(gramsPerUnit)
      // 3장 = 54g → 54/100 * 1000 = 540원
      final cost = calculateIngredientCost(
        quantity: 3,
        recipeUnit: '장',
        price: price(unit: 'g', unitSize: 100, pricePerUnit: 1000),
        gramsPerUnit: {'장': 18},
      );
      // budgetToGrams('장', ...) → gramsPerUnit['장']=18 우선, fallback=20
      // gramsPerUnit에 '장': 18이 있으므로 3*18=54g
      expect(cost, closeTo(540, 0.01));
    });

    test('동의어 단위 — T vs g', () {
      // 레시피: 1T=1큰술=15g, 가격: 100g당 3000원 → 450원
      final cost = calculateIngredientCost(
        quantity: 1,
        recipeUnit: 'T',
        price: price(unit: 'g', unitSize: 100, pricePerUnit: 3000),
        gramsPerUnit: {},
      );
      expect(cost, closeTo(450, 0.01));
    });

    test('괄호 수식어 포함 단위 — 개 (큰것) vs 개', () {
      // '개 (큰것)' → 정규화 '개', price unit '개' → 동일 단위
      // 2개, 1개당 800원 → 1600원
      final cost = calculateIngredientCost(
        quantity: 2,
        recipeUnit: '개 (큰것)',
        price: price(unit: '개', unitSize: 1, pricePerUnit: 800),
        gramsPerUnit: {},
      );
      expect(cost, closeTo(1600, 0.01));
    });

    test('변환 불가 단위는 직접 계산으로 폴백', () {
      // 레시피: 1 '?모름', 가격: 100g당 1000원
      // 폴백: (1 / 100) * 1000 = 10원
      final cost = calculateIngredientCost(
        quantity: 1,
        recipeUnit: '?모름?',
        price: price(unit: 'g', unitSize: 100, pricePerUnit: 1000),
        gramsPerUnit: {},
      );
      expect(cost, closeTo(10, 0.01));
    });
  });

  // ---------------------------------------------------------------------------
  // ShoppingItem 엔티티 테스트
  // ---------------------------------------------------------------------------

  group('ShoppingItem', () {
    test('inFridge=false 인 항목이 구매 목록에 포함', () {
      const item = ShoppingItem(
        ingredientName: '당근',
        requiredQuantity: 2,
        unit: '개',
        inFridge: false,
        recipeNames: ['불고기'],
      );
      expect(item.inFridge, isFalse);
    });

    test('inFridge=true 인 항목은 보유 중으로 분류', () {
      const item = ShoppingItem(
        ingredientName: '간장',
        requiredQuantity: 3,
        unit: '큰술',
        inFridge: true,
        recipeNames: ['불고기', '된장찌개'],
      );
      expect(item.inFridge, isTrue);
    });

    test('isEstimated 기본값은 false', () {
      const item = ShoppingItem(
        ingredientName: '소금',
        requiredQuantity: 1,
        unit: '작은술',
        inFridge: false,
        recipeNames: [],
      );
      expect(item.isEstimated, isFalse);
    });

    test('estimatedCost 없을 수 있음', () {
      const item = ShoppingItem(
        ingredientName: '알 수 없는 재료',
        requiredQuantity: 100,
        unit: 'g',
        inFridge: false,
        recipeNames: [],
      );
      expect(item.estimatedCost, isNull);
    });

    test('구매 필요 목록 필터링 — inFridge=false 항목만', () {
      final items = [
        const ShoppingItem(
          ingredientName: '당근',
          requiredQuantity: 2,
          unit: '개',
          inFridge: false,
          recipeNames: ['불고기'],
          estimatedCost: 600,
        ),
        const ShoppingItem(
          ingredientName: '간장',
          requiredQuantity: 3,
          unit: '큰술',
          inFridge: true,
          recipeNames: ['불고기'],
        ),
        const ShoppingItem(
          ingredientName: '돼지고기',
          requiredQuantity: 200,
          unit: 'g',
          inFridge: false,
          recipeNames: ['불고기'],
          estimatedCost: 2400,
        ),
      ];

      final toBuy = items.where((i) => !i.inFridge).toList();
      final inFridge = items.where((i) => i.inFridge).toList();

      expect(toBuy.length, 2);
      expect(inFridge.length, 1);
      expect(toBuy.map((i) => i.ingredientName), containsAll(['당근', '돼지고기']));
      expect(inFridge.first.ingredientName, '간장');
    });

    test('구매 목록 예상 총액 계산', () {
      final toBuy = [
        const ShoppingItem(
          ingredientName: '당근',
          requiredQuantity: 2,
          unit: '개',
          inFridge: false,
          recipeNames: ['불고기'],
          estimatedCost: 600,
        ),
        const ShoppingItem(
          ingredientName: '돼지고기',
          requiredQuantity: 200,
          unit: 'g',
          inFridge: false,
          recipeNames: ['불고기'],
          estimatedCost: 2400,
          isEstimated: false,
        ),
      ];

      final total = toBuy.fold(
        0.0,
        (sum, item) => sum + (item.estimatedCost ?? 0),
      );
      expect(total, closeTo(3000, 0.01));
    });

    test('정렬 — 구매 필요 항목이 보유 항목보다 앞에 위치', () {
      final items = [
        const ShoppingItem(
          ingredientName: '간장',
          requiredQuantity: 3,
          unit: '큰술',
          inFridge: true,
          recipeNames: [],
        ),
        const ShoppingItem(
          ingredientName: '당근',
          requiredQuantity: 2,
          unit: '개',
          inFridge: false,
          recipeNames: [],
        ),
        const ShoppingItem(
          ingredientName: '마늘',
          requiredQuantity: 5,
          unit: '개',
          inFridge: false,
          recipeNames: [],
        ),
      ];

      final sorted = [...items]..sort((a, b) {
          if (a.inFridge != b.inFridge) return a.inFridge ? 1 : -1;
          return a.ingredientName.compareTo(b.ingredientName);
        });

      expect(sorted[0].inFridge, isFalse);
      expect(sorted[1].inFridge, isFalse);
      expect(sorted[2].inFridge, isTrue);
      // 구매 필요 항목 내에서는 이름 순
      expect(sorted[0].ingredientName, '당근');
      expect(sorted[1].ingredientName, '마늘');
    });
  });
}
