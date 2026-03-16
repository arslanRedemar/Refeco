# 기능 요구사항 폼 — 예산 / 식재료 비용

---

## 기능명
예산 관리 (Budget)

## 기능 설명
활성 식단 플랜의 레시피별·식사별·일별 식재료 비용을 계산하고 일별 예산 한도를 설정하는 기능.
식재료 가격은 `assets/data/ingredient_prices.json`에 저장된 기본값을 제공하며, 재료명은 `ingredients.json`의 이름과 정확히 일치한다.
사용자가 개별 가격을 직접 수정할 수 있으며, 수정 값은 Drift DB에 저장되어 JSON 기본값을 덮어쓴다.
향후 외부 식재료 가격 API 서버 연동을 위해 `PriceRepository` 추상 인터페이스로 교체 지점(swap point)을 설계한다.

---

## 데이터 모델

### 가격 데이터 소스 (우선순위 순)

| 소스 | 경로 | 설명 |
|------|------|------|
| Drift DB | `ingredient_prices` 테이블 | 사용자 재정의 가격 (최우선) |
| JSON 에셋 | `assets/data/ingredient_prices.json` | 기본 가격 (249개, ingredients.json 이름과 1:1 매핑) |
| 추정값 폴백 | — | 매칭 실패 시 500원/100g, isEstimated=true |

> 재료명 매칭 순서:
> 1. Drift DB 양방향 부분 매칭 (사용자 재정의 우선)
> 2. `ingredient_prices.json` **정확한 이름 매칭** (ingredients.json과 동일 이름)
> 3. `ingredient_prices.json` 양방향 부분 매칭 (레시피 재료명 변형 폴백)

### IngredientPricesTable (Drift DB 테이블 — 사용자 재정의 가격 저장)

| 필드 | 타입 | 설명 |
|------|------|------|
| ingredientName | TEXT (PK) | 재료명 (ingredients.json과 동일 이름 권장) |
| pricePerUnit | REAL | 단위당 가격 (원) |
| unit | TEXT | 단위 (g, ml, 개, 큰술 등) |
| unitSize | REAL | 단위 크기 (예: 100 → 100g당, 1 → 개당/큰술당) |
| isUserDefined | INTEGER (bool) | 사용자가 직접 수정한 가격 여부 |
| updatedAt | INTEGER (DateTime) | 마지막 수정 시각 (millisecondsSinceEpoch) |

> `AppDatabase.schemaVersion = 4`로 등록됨.

### 도메인 엔티티 (DB 없음, Freezed 파생 계산 결과)

#### IngredientPrice
| 필드 | 타입 | 설명 |
|------|------|------|
| ingredientName | String | 재료명 |
| pricePerUnit | double | 단위당 가격 (원) |
| unit | String | 단위 (g, ml, 개) |
| unitSize | double | 단위 크기 |
| isUserDefined | bool | 사용자 재정의 여부 (기본값: false) |

#### IngredientCostItem
| 필드 | 타입 | 설명 |
|------|------|------|
| ingredientName | String | 재료명 |
| requiredQuantity | double | 레시피 내 필요 수량 |
| unit | String | 단위 |
| unitCost | double | 계산된 비용 (원) |
| isEstimated | bool | 가격 데이터 없어 추정값 여부 (기본값: false) |

#### RecipeCost
| 필드 | 타입 | 설명 |
|------|------|------|
| recipeId | String | 레시피 ID |
| recipeName | String | 레시피 이름 |
| totalCost | double | 총 재료비 합계 (원) |
| items | List\<IngredientCostItem\> | 재료별 비용 목록 |
| hasEstimated | bool | 추정 가격 포함 여부 (기본값: false) |

#### DailyMealCost
| 필드 | 타입 | 설명 |
|------|------|------|
| date | DateTime | 날짜 |
| mealType | String | 식사 유형 (breakfast/lunch/dinner/snack) |
| entries | List\<RecipeCost\> | 해당 식사의 레시피별 비용 |
| mealTotalCost | double | 식사 합계 비용 |

### 예산 한도 (SharedPreferences — DB 아님)
- 키: `daily_budget_limit` (double, 기본값 0 = 한도 없음, 단위: 원)

---

## 내장 가격 데이터 (assets/data/ingredient_prices.json)

> 2024~2025년 한국 마트 기준 평균 시세.
> `ingredients.json`의 249개 재료명과 **1:1 정확한 이름 매핑**.
> g/ml 단위: unitSize=100 (100g/100ml당 원화).
> 개/마리/모/봉지/대/공기/큰술/약간 등 단품 단위: unitSize=1.

JSON 스키마 (항목당):
```json
{
  "name": "계란",          // ingredients.json의 정확한 재료명
  "pricePerUnit": 200.0,   // 단위당 가격 (원)
  "unit": "개",            // 단위
  "unitSize": 1.0          // 단위 크기
}
```

> 재료명 매칭 우선순위:
> 1. Drift DB (사용자 재정의) — 양방향 부분 매칭
> 2. ingredient_prices.json **정확한 이름 매칭**
> 3. ingredient_prices.json 양방향 부분 매칭 (레시피 재료명이 다를 경우 폴백)
> 4. 매칭 실패 → `isEstimated = true`, 500원/100g 추정 (`_kFallbackPricePer100 = 500.0`)

---

## CRUD 정의

| 구분 | 화면/액션 | 설명 |
|------|-----------|------|
| CREATE | 없음 | 가격 데이터는 기본값에서 파생 |
| READ | 예산 화면 (`/budget`) | 활성 플랜 일별·식사별·레시피별 비용 표시 |
| READ | 레시피 상세 화면 하단 | `recipeCostProvider`로 1인분 예상 비용 표시 |
| UPDATE | 가격 설정 화면 (`/budget/prices`) | 개별 재료 가격 사용자 재정의 (`upsertUserPrice`) |
| UPDATE | 예산 화면 — 한도 설정 다이얼로그 | 일별 예산 한도 설정 (SharedPreferences) |
| DELETE | 가격 설정 화면 — 개별 초기화 버튼 | 단일 재료 사용자 재정의 가격 초기화 (`resetUserPrice`) |
| DELETE | 가격 설정 화면 — 전체 초기화 버튼 | 모든 사용자 재정의 가격 초기화 (`resetAllUserPrices`) |

---

## 인터페이스 문구

| 위치 | 문구 | 수정 가능 여부 |
|------|------|---------------|
| 화면 제목 | `예산 관리` | ✅ 수정 가능 |
| 가격 설정 화면 제목 | `식재료 가격 설정` | ✅ 수정 가능 |
| 예산 한도 라벨 | `일별 예산 한도` | ✅ 수정 가능 |
| 예산 한도 없음 | `한도 없음` | ✅ 수정 가능 |
| 일별 합계 라벨 | `일별 합계` | ✅ 수정 가능 |
| 식사 유형: 아침 | `아침` | ✅ 수정 가능 |
| 식사 유형: 점심 | `점심` | ✅ 수정 가능 |
| 식사 유형: 저녁 | `저녁` | ✅ 수정 가능 |
| 식사 유형: 간식 | `간식` | ✅ 수정 가능 |
| 예산 초과 경고 | `예산 초과 ({amount}원 초과)` | ✅ 수정 가능 |
| 가격 추정 안내 (BottomSheet) | `* 가격 데이터 없음 — 추정값` | ✅ 수정 가능 |
| 가격 추정 안내 (BudgetScreen) | `* 추정값 포함` | ✅ 수정 가능 |
| 사용자 재정의 표시 | `수정됨` | ✅ 수정 가능 |
| 활성 플랜 없음 | `활성 식단 플랜이 없습니다.` | ✅ 수정 가능 |
| 가격 초기화 확인 | `모든 수정된 가격을 기본값으로 초기화하시겠습니까?` | ✅ 수정 가능 |
| 가격 초기화 완료 | `기본값으로 초기화되었습니다.` | ✅ 수정 가능 |
| 가격 저장 완료 | `가격이 저장되었습니다.` | ✅ 수정 가능 |
| 예산 저장 완료 | `예산 한도가 설정되었습니다.` | ✅ 수정 가능 |
| 레시피 비용 없음 | `가격 정보 없음` | ✅ 수정 가능 |
| 레시피 추정 포함 안내 | `* 일부 재료 가격이 추정값입니다.` | ✅ 수정 가능 |

---

## 화면 목록

| 화면명 | 경로 | 설명 |
|--------|------|------|
| BudgetScreen | `/budget` | 활성 플랜 일별·식사별 비용 + 예산 한도 설정 |
| PriceSettingsScreen | `/budget/prices` | 재료별 단가 조회·수정 |

---

## 네비게이션

- 내비게이션 바 탭 없음 (기존 5탭 유지)
- 접근 경로:
  - 대시보드 AppBar 예산 아이콘(wallet icon) → `/budget` (구현됨)
  - 식단 플랜 상세 화면 AppBar 예산 아이콘 → `/budget` (구현됨)
  - 예산 화면 AppBar 설정 아이콘(settings) → `/budget/prices`
  - 레시피 상세 화면 하단 비용 섹션 → 비용 정보 표시 (별도 네비게이션 없음)
- 라우트 경로 상수:
  - `RoutePaths.budget = '/budget'`
  - `RoutePaths.budgetPrices = '/budget/prices'`
- GoRouter에서 budget 라우트는 Shell 바깥 full-screen 라우트로 등록됨 (shopping 라우트와 동일 방식)

---

## 상태 관리 (Riverpod)

| Provider | 타입 | 설명 |
|----------|------|------|
| `ingredientPricesJsonProvider` | `Future<Map<String,(double,String,double)>>` | ingredient_prices.json 로드 (name → (price, unit, unitSize)) |
| `priceRepositoryProvider` | `Future<PriceRepository>` | BuiltinPriceRepositoryImpl + JSON 데이터 (향후 Remote로 교체) |
| `ingredientPricesProvider` | `Future<List<IngredientPrice>>` | 전체 재료 가격 목록 (JSON 기본값 + 사용자 재정의 병합) |
| `recipeCostProvider(recipeId)` | `Future<RecipeCost>` | 레시피 1인분 재료비 계산 |
| `dailyMealCostsProvider(planId)` | `Future<Map<String, List<DailyMealCost>>>` | 플랜 날짜별(ISO 'yyyy-MM-dd' 문자열 키) 식사별 비용 |
| `dailyBudgetLimitProvider` | `Future<double>` | 일별 예산 한도 (SharedPreferences, async) |
| `budgetNotifierProvider` | `BudgetNotifier` | 예산 한도·가격 CRUD |

> `dailyMealCostsProvider` 주의: 폼 원안의 `Map<DateTime, ...>`이 아닌 `Map<String, List<DailyMealCost>>`로 구현됨.
> 날짜 키는 `'yyyy-MM-dd'` 형식 ISO 문자열. Freezed DateTime 키 직렬화 문제 회피를 위한 설계.
>
> `dailyBudgetLimitProvider` 주의: 폼 원안의 동기 `double`이 아닌 `Future<double>`로 구현됨.
> UI에서 `ref.watch(dailyBudgetLimitProvider)` → `AsyncValue<double>` 반환.
>
> `recipeCostProvider` 계산 로직:
> 1. `recipeByIdProvider(recipeId)`에서 재료 목록 조회
> 2. `priceRepositoryProvider.getPriceFor(name)`으로 재료별 가격 조회 (양방향 부분 매칭)
> 3. `requiredQuantity / unitSize * pricePerUnit` 로 비용 계산
> 4. 매칭 실패 시 `isEstimated = true` + `_kFallbackPricePer100 (500.0)` 원/100g 추정

### 새로고침 대상 Provider

| 액션 | invalidate 대상 |
|------|----------------|
| `setDailyBudgetLimit` | `dailyBudgetLimitProvider` |
| `upsertUserPrice` | `ingredientPricesProvider` |
| `resetUserPrice` | `ingredientPricesProvider` |
| `resetAllUserPrices` | `ingredientPricesProvider` |

> `ingredientPricesProvider` invalidate 시 `recipeCostProvider` / `dailyMealCostsProvider`는
> 내부적으로 `priceRepositoryProvider`를 watch하므로 자동 재계산됨.

---

## 화면 구성

### BudgetScreen

```
AppBar
  제목: "예산 관리"
  actions: [IconButton(Icons.settings_outlined → /budget/prices)]

_BudgetLimitTile (Card > ListTile)
  leading: Icons.account_balance_wallet_outlined
  title: "일별 예산 한도"
  trailing: 한도금액+"원" or "한도 없음" (회색)
  onTap: → 금액 입력 AlertDialog
    TextField (숫자 입력, hintText: "0 = 한도 없음", suffixText: "원")
    [취소] [저장(FilledButton)]

─── [날짜별 그룹 (_DateGroup)] ────────────
[날짜 헤더 Row]
  '년 월 일' 형식 + 일별합계+"원" (초과 시 red)
  + [예산 초과 배지 Container] (초과 시: "예산 초과 ({금액}원 초과)")

  [식사 유형 ExpansionTile (_MealTypeExpansionTile)]
    title Row: 식사유형명(한국어) | Spacer | 식사합계+"원"(회색)
    children:
      [레시피 ListTile (_RecipeCostTile)]
        title: 레시피명 (없으면 "알 수 없는 레시피")
        subtitle: "* 추정값 포함" (hasEstimated == true, orange)
        trailing: 비용+"원" or "가격 정보 없음"(회색)
        onTap → BudgetDetailSheet (showModalBottomSheet)

활성 플랜 없음: _EmptyBudgetView
  Icons.account_balance_wallet_outlined (64px, grey)
  "활성 식단 플랜이 없습니다."
  "식단 플랜을 생성하고 활성화하면\n예상 식재료 비용을 확인할 수 있습니다."
```

### PriceSettingsScreen

```
AppBar
  제목: "식재료 가격 설정"
  actions: [IconButton(Icons.restore_outlined → 전체 초기화 AlertDialog)]

TextField (검색바, filled, border: none)
  prefixIcon: Icons.search
  hintText: "재료명 검색..."
  suffixIcon: Icons.clear (검색어 있을 때)

ListView (정렬: 사용자 재정의 먼저, 이후 가나다 순)
  ListTile
    title Row: 재료명 + [수정됨 뱃지] (isUserDefined == true)
    subtitle: '{unitSize}{unit}당'
    trailing: '{pricePerUnit}원'
    onTap → 가격 수정 AlertDialog
      TextField (숫자 입력, suffixText: "원")
      [초기화(isUserDefined일 때)] [취소] [저장(FilledButton)]

전체 초기화 AlertDialog
  title: "전체 초기화"
  content: "모든 수정된 가격을 기본값으로 초기화하시겠습니까?"
  [취소] [초기화(FilledButton)]
```

### 레시피 비용 상세 BottomSheet (BudgetDetailSheet)

```
DraggableScrollableSheet
  initialChildSize: 0.5, minChildSize: 0.3, maxChildSize: 0.9

  드래그 핸들 (회색 바)

  헤더 Row
    Column: 레시피명(titleMedium) + "총 {totalCost}원"(bodySmall, grey)
    IconButton(Icons.close)

  Divider

  컬럼 헤더 Row: 재료(flex3) | 필요량(flex2, center) | 비용(flex2, end)

  Divider

  ListView (scrollController 연결)
    Row per item:
      재료명(flex3) + "* 가격 데이터 없음 — 추정값"(orange, isEstimated)
      '{quantity} {unit}'(flex2, center, grey)
      '{unitCost}원'(flex2, end, orange if isEstimated)
```

### 레시피 상세 화면 연동 (_RecipeCostSection)

```
─── 예상 비용 ──────────────
Card > ListTile
  title: "1인분 예상 비용"
  trailing: "{cost}원" (primary색) or "가격 정보 없음" (grey)
  subtitle: "* 일부 재료 가격이 추정값입니다." (hasEstimated == true, orange, fontSize 11)
```

---

## 기존 피처 연동

| 연동 Provider/UseCase | 피처 | 용도 |
|----------------------|------|------|
| `recipeByIdProvider(id)` | recipe | 레시피 재료 목록 조회 |
| `mealPlanByIdProvider(planId)` | meal_plan | 플랜 entries 조회 |
| `mealPlansProvider` | meal_plan | 활성 플랜 목록 조회 (BudgetScreen) |
| `recipeCostProvider(id)` | budget (신규) | 레시피 상세 화면 비용 섹션 표시 |
| `dailyMealCostsProvider(planId)` | budget (신규) | 식단 플랜 상세 화면 예산 요약 |
| `appDatabaseProvider` | core | PriceDao 접근 |

> 수정된 기존 파일:
> - `lib/features/recipe/presentation/screens/recipe_detail_screen.dart` — 하단에 `_RecipeCostSection` 추가
> - `lib/features/meal_plan/presentation/screens/meal_plan_detail_screen.dart` — AppBar에 wallet 아이콘 추가
> - `lib/features/dashboard/presentation/screens/dashboard_screen.dart` — AppBar에 wallet 아이콘 추가
> - `lib/core/router/route_paths.dart` — `budget`, `budgetPrices` 경로 추가
> - `lib/core/router/app_router.dart` — `/budget`, `/budget/prices` 라우트 등록 (shell 외부 full-screen)
> - `lib/database/app_database.dart` — `IngredientPricesTable` 등록, `priceDao` 추가, `schemaVersion = 4`로 증가, `onUpgrade` 마이그레이션 작성

---

## 아키텍처 설계 (PriceRepository swap point)

```
PriceRepository (abstract, domain/repositories/)
  ├── BuiltinPriceRepositoryImpl    ← 현재 구현 (하드코딩 + DB 오버라이드)
  └── RemotePriceRepositoryImpl     ← 미래 구현 (외부 API)

priceRepositoryProvider:
  ref.watch(priceRepositoryProvider)
  → 현재: BuiltinPriceRepositoryImpl(db.priceDao)
  → 미래: RemotePriceRepositoryImpl(ref.watch(httpClientProvider))
  (한 줄 변경으로 교체 가능)

PriceDao 주요 메서드:
  - watchAllPrices() → Stream<List<IngredientPricesTableData>>  (리액티브 스트림)
  - getAllPrices()   → Future<List<IngredientPricesTableData>>  (일회성 조회)
  - upsertPrice(companion) → Future<void>                       (insertOnConflictUpdate)
  - deleteUserDefinedPrice(ingredientName) → Future<void>       (단일 초기화)
  - deleteAllUserDefinedPrices() → Future<void>                 (전체 초기화)
```

---

## 구현 이력

| 날짜 | 내용 |
|------|------|
| 2026-02-18 | Budget 기능 전체 구현 완료. IngredientPricesTable + PriceDao, BuiltinPriceRepositoryImpl (50종 내장 가격), Freezed 엔티티 4종, 6개 Provider + BudgetNotifier, BudgetScreen / PriceSettingsScreen / BudgetDetailSheet UI, RecipeDetailScreen 비용 섹션, MealPlanDetailScreen + DashboardScreen AppBar 예산 아이콘, GoRouter 라우트 등록. |
| 2026-02-18 | 가격 데이터 하드코딩(50종) → `assets/data/ingredient_prices.json`(249종) 이관. `ingredients.json` 재료명과 1:1 매핑. `ingredientPricesJsonProvider` 추가, `priceRepositoryProvider` async화, `BuiltinPriceRepositoryImpl` JSON 데이터 수신으로 변경. 정확한 이름 매칭(exact match) 우선, 부분 매칭(partial) 폴백. |

---

## 미구현 / 개선 필요 사항

- [x] `IngredientPricesTable` Drift 테이블 정의 + `PriceDao` 작성
- [x] `AppDatabase`에 테이블 등록, `schemaVersion` 증가 (→ 4), `onUpgrade` 마이그레이션
- [x] `IngredientPrice`, `IngredientCostItem`, `RecipeCost`, `DailyMealCost` Freezed 엔티티 생성
- [x] `PriceRepository` 추상 인터페이스 생성
- [x] `BuiltinPriceRepositoryImpl` 구현 (하드코딩 50종 + DB 오버라이드 병합)
- [x] `priceRepositoryProvider` / `ingredientPricesProvider` / `recipeCostProvider` / `dailyMealCostsProvider` / `dailyBudgetLimitProvider` / `BudgetNotifier` 구현
- [x] `BudgetScreen` UI 구현 (날짜·식사·레시피별 비용 그룹)
- [x] `PriceSettingsScreen` UI 구현 (검색 + 수정 다이얼로그 + 초기화)
- [x] `BudgetDetailSheet` (레시피 재료별 비용 BottomSheet) 구현
- [x] `RoutePaths.budget` / `RoutePaths.budgetPrices` 추가 + GoRouter 등록
- [x] `RecipeDetailScreen` 하단 비용 섹션 추가
- [x] `MealPlanDetailScreen` AppBar에 예산 아이콘 추가
- [x] `DashboardScreen` AppBar에 예산 아이콘 추가
- [x] 가격 데이터 하드코딩(50종) → `assets/data/ingredient_prices.json`(249종) 이관. `ingredients.json` 재료명과 1:1 매핑
- [x] `ingredientPricesJsonProvider` 추가 (JSON rootBundle 로드), `priceRepositoryProvider` async화
- [x] `BuiltinPriceRepositoryImpl` — JSON 데이터 수신, 정확한 이름 매칭(exact) 우선 + 부분 매칭 폴백
