# 기능 요구사항 폼 — 구매 목록

---

## 기능명
구매 목록 (Shopping List)

## 기능 설명
활성 식단 플랜에서 필요한 모든 재료를 집계하고, 냉장고에 없는 재료를 "구매 필요 목록"으로 표시.
파생 데이터(derived data)로 처리하며 별도 DB 테이블을 두지 않는다.
사용자가 "냉장고 재료만 사용" 모드를 활성화하면 식단 플랜 자동 생성(`GenerateMealPlan` UseCase) 및
레시피 추천(`recommendedRecipesProvider`) 시 냉장고에 보유한 재료로만 구성 가능한 레시피로 한정한다.

---

## 데이터 모델

### ShoppingItem (도메인 엔티티 — DB 테이블 없음, 파생 계산 결과)
| 필드 | 타입 | 기본값 | 설명 |
|------|------|--------|------|
| ingredientName | String | - | 재료명 |
| requiredQuantity | double | - | 필요 수량 합산 |
| unit | String | - | 단위 (g, ml, 개 등) |
| inFridge | bool | - | 냉장고 보유 여부 |
| recipeNames | List\<String\> | - | 해당 재료가 필요한 레시피 이름 목록 |
| estimatedCost | double? | null | 예상 비용 (₩). `priceRepository.getPriceFor()`로 조회. 가격 데이터 없으면 500원/100g 추정값. |
| isEstimated | bool | false | `estimatedCost`가 폴백 추정값이면 true |

> DB 테이블 신규 추가 없음. 모든 데이터는 `mealPlansProvider`, `recipeByIdProvider`, `fridgeItemsProvider`, `priceRepositoryProvider`를 조합해 계산한다.

### 냉장고만 모드 (SharedPreferences — DB 아님)
- 키: `fridge_only_mode` (bool, 기본값 false)

---

## CRUD 정의

| 구분 | 화면/액션 | 설명 |
|------|-----------|------|
| CREATE | 없음 | 파생 데이터로 자동 계산 |
| READ | 구매 목록 화면 (`/shopping`) | 활성 플랜 재료 - 냉장고 재료 계산 결과 표시 |
| UPDATE | 구매 목록 화면 — SwitchListTile | "냉장고 재료만 사용" 토글 (SharedPreferences 저장) |
| DELETE | 없음 | 파생 데이터로 삭제 개념 없음 |

---

## 인터페이스 문구

| 위치 | 문구 | 수정 가능 여부 |
|------|------|---------------|
| 화면 제목 | `구매 목록` | ✅ 수정 가능 |
| 냉장고만 모드 라벨 | `냉장고 재료만 사용` | ✅ 수정 가능 |
| 냉장고만 모드 설명 | `활성화하면 보유한 재료로만 레시피를 추천합니다.` | ✅ 수정 가능 |
| 구매 필요 섹션 헤더 | `구매 필요 ({N}개)` | ✅ 수정 가능 |
| 보유 재료 섹션 헤더 | `보유 중 ({N}개)` | ✅ 수정 가능 |
| 활성 플랜 없음 안내 | `활성 식단 플랜이 없습니다.` | ✅ 수정 가능 |
| 모든 재료 보유 안내 | `모든 재료가 준비되어 있습니다! 🎉` | ✅ 수정 가능 |
| 로딩 오류 | `오류: {error}` | ✅ 수정 가능 |

---

## 화면 목록

| 화면명 | 경로 | 설명 |
|--------|------|------|
| ShoppingListScreen | `/shopping` | 구매 필요 목록 + 보유 재료 목록 + 냉장고만 모드 토글 |

---

## 네비게이션

- 내비게이션 바 탭 없음 (기존 5탭 유지)
- 접근 경로:
  - 대시보드 화면 AppBar 장바구니 아이콘 → `/shopping`
  - 식단 플랜 상세 화면(`/meal-plan/:planId`) AppBar 장바구니 아이콘 → `/shopping`
- 라우트 경로 상수: `RoutePaths.shopping = '/shopping'`

---

## 상태 관리 (Riverpod)

| Provider | 타입 | 설명 |
|----------|------|------|
| `shoppingListProvider` | `Future<List<ShoppingItem>>` | 활성 플랜 재료 - 냉장고 재료 계산 결과 + 가격 포함 |
| `fridgeOnlyModeProvider` | `bool` | 냉장고 재료만 사용 모드 (SharedPreferences) |
| `shoppingListNotifierProvider` | `ShoppingListNotifier` | 냉장고만 모드 토글 (SharedPreferences 쓰기) |
| `priceRepositoryProvider` *(budget)* | `Future<PriceRepository>` | 가격 조회에 재사용 (budget 피처 공유) |

> `shoppingListProvider` 계산 로직:
> 1. `mealPlansProvider`에서 `isActive == true`인 플랜 필터링
> 2. 활성 플랜의 모든 `MealPlanEntry.recipeId`에 대해 `recipeByIdProvider` 조회
> 3. 각 레시피의 `ingredients`에서 재료명·수량·단위 수집 (동일 재료명은 수량 합산)
> 4. `fridgeItemsProvider`에서 보유 재료명 집합 추출
> 5. 각 ShoppingItem.inFridge 판별 — fridge items의 name과 ingredientName 대조
> 6. `priceRepositoryProvider`로 재료별 가격 조회 → `estimatedCost` 계산
>    - 매칭: `cost = requiredQuantity / unitSize * pricePerUnit`
>    - 폴백(매칭 없음): `cost = requiredQuantity / 100 * 500` (₩500/100g), `isEstimated = true`

---

## 화면 구성

### ShoppingListScreen

```
AppBar
  제목: "구매 목록"

SwitchListTile (최상단 고정)
  title: "냉장고 재료만 사용"
  subtitle: "활성화하면 보유한 재료로만 레시피를 추천합니다."
  value: fridgeOnlyModeProvider
  onChanged: ShoppingListNotifier.toggleFridgeOnlyMode

─────────────────────────────────
[활성 플랜 없음 분기]
  Center → Text("활성 식단 플랜이 없습니다.")

[활성 플랜 있음 분기]
  ─── 구매 필요 ({N}개) ───────────
  ListView — inFridge == false 항목
    ListTile
      leading: Icon(shopping_cart, color: red)
      title: 재료명
      trailing: Column
        "필요량 + 단위"
        "₩{가격}" (실제 가격, primary 색상) 또는 "~₩{가격}" (추정값, outline 색상)
      subtitle: "필요한 레시피: {레시피명1}, {레시피명2}"

  _TotalCostCard (구매 필요 항목 하단, 고정)
    receipt_long 아이콘
    "예상 구매 총액"  /  추정값 포함 시 "* 가격 데이터 없는 항목은 추정값(500원/100g) 적용"
    우측: "₩{total}" 또는 "~₩{total}" (추정 포함 시)

  ─── 보유 중 ({N}개) ────────────
  ExpansionTile (기본 접힘)
    ListTile (각 항목)
      leading: Icon(check_circle, color: green)
      title: 재료명
      trailing: "필요량 + 단위"
      subtitle: "필요한 레시피: {레시피명1}, ..."

  [구매 필요 항목 없음 분기]
    Center → Text("모든 재료가 준비되어 있습니다! 🎉")
```

---

## 기존 피처 연동

| 연동 Provider/UseCase | 피처 | 용도 |
|----------------------|------|------|
| `mealPlansProvider` | meal_plan | 활성 플랜 목록 조회 |
| `recipeByIdProvider(id)` | recipe | 플랜 entry별 레시피 재료 목록 조회 |
| `fridgeItemsProvider` | fridge | 보유 재료 집합 |
| `fridgeOnlyModeProvider` | shopping_list (신규) | `recommendedRecipesProvider` 파라미터로 전달 |
| `GenerateMealPlan` UseCase | meal_plan | `fridgeOnlyMode` 파라미터 추가 필요 |
| `priceRepositoryProvider` | budget | 재료별 가격 조회 (`ingredient_prices` 테이블 + JSON 기본값) |

> `fridgeOnlyMode` 연동 시 변경 필요 파일:
> - `lib/features/recipe/presentation/providers/recipe_providers.dart` — `recommendedRecipesProvider`에 `fridgeOnlyMode` watch 추가
> - `lib/features/meal_plan/domain/usecases/generate_meal_plan.dart` — `fridgeOnlyMode` 파라미터 추가, 재료 매칭 1.0 미만 레시피 제외 로직 추가
> - `lib/features/meal_plan/presentation/providers/meal_plan_providers.dart` — `generateAndSavePlan`에서 `fridgeOnlyModeProvider` read 추가

---

## 구현 이력

| 날짜 | 내용 |
|------|------|
| 2026-02-18 | `ShoppingItem` 도메인 엔티티 (Freezed) 구현 완료 |
| 2026-02-18 | `shoppingListProvider` 계산 로직 구현 완료 (활성 플랜 재료 집계 + 냉장고 보유 여부 판별) |
| 2026-02-18 | `fridgeOnlyModeProvider` / `ShoppingListNotifier` (SharedPreferences 연동) 구현 완료 |
| 2026-02-18 | `ShoppingListScreen` UI 구현 완료 (SwitchListTile + 구매 필요 섹션 + 보유 섹션 ExpansionTile) |
| 2026-02-18 | `RoutePaths.shopping` 추가 + GoRouter 등록 완료 |
| 2026-02-18 | 대시보드·식단 플랜 상세 화면 AppBar 장바구니 아이콘 추가 완료 |
| 2026-02-18 | `recommendedRecipesProvider`에 `fridgeOnly` 파라미터 연동 완료 |
| 2026-02-18 | `GenerateMealPlanParams`에 `fridgeOnly` 파라미터 추가, `generateAndSavePlan`에서 `fridgeOnlyModeProvider` read 연동 완료 |
| 2026-02-18 | `ShoppingItem`에 `estimatedCost`(double?), `isEstimated`(bool) 필드 추가 |
| 2026-02-18 | `shoppingListProvider`에 `priceRepositoryProvider` 연동 — 재료별 가격 조회 후 `estimatedCost` 계산 (없으면 500원/100g 폴백) |
| 2026-02-18 | `_ShoppingItemTile` trailing에 가격 표시 추가 (실제가격: primary색, 추정값: outline색 `~₩N`) |
| 2026-02-18 | `_TotalCostCard` 위젯 추가 — 구매 필요 항목 하단에 예상 총액 카드 표시 |

## 미구현 / 개선 필요 사항

- [x] `ShoppingItem` 도메인 엔티티 생성 (Freezed)
- [x] `shoppingListProvider` 계산 로직 구현
- [x] `fridgeOnlyModeProvider` / `ShoppingListNotifier` (SharedPreferences 연동)
- [x] `ShoppingListScreen` UI 구현 (SwitchListTile + 구매 필요 섹션 + 보유 섹션 ExpansionTile)
- [x] `RoutePaths.shopping` 추가 + GoRouter 등록
- [x] 대시보드·식단 플랜 상세 화면 AppBar에 장바구니 아이콘 추가
- [x] `recommendedRecipesProvider`에 `fridgeOnlyMode` 연동
- [x] `GenerateMealPlan` UseCase에 `fridgeOnlyMode` 파라미터 추가
- [x] `ingredient_prices` 가격 표시 — `priceRepositoryProvider` 연동, `estimatedCost`/`isEstimated` 필드 추가
- [x] `_ShoppingItemTile` 가격 표시 (trailing Column, 추정값 구분 색상)
- [x] `_TotalCostCard` — 구매 필요 항목 예상 총액 카드
- [ ] 구매 목록 공유 기능 (클립보드 복사 또는 외부 공유)
- [ ] 재료별 구매 체크 기능 (구매 완료 표시, 앱 재시작 시 초기화)
