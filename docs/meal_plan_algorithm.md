# MEAL_PLAN 생성 알고리즘 브리핑

> 기준 파일: `lib/features/meal_plan/domain/usecases/generate_meal_plan.dart`
> 스코어링: `lib/features/recipe/domain/usecases/recommend_recipes.dart`
> 최종 업데이트: 2026-03-09

---

## 전체 흐름 개요

```
입력 파라미터 (diseaseNutrientLimits는 DB에서 로드)
    ↓
[사전 필터] requiredTags 적용
    ↓
[날짜 루프] startDate ~ endDate 순회
    └─ [끼니 루프] mealTypes 순회 (아침/점심/저녁/간식)
           ├─ [A] 주요리 선택
           │      RecommendRecipes → 다양성 필터 → [NEW] 일일 예산 하드 필터 → 노이즈 정렬
           │      선택 후 → dailyNutrition 누적
           └─ [B] 반찬 선택 × sideCount (최소 1개)
                  남은음식 우선 → [NEW] 일일 예산 하드 필터 → 레시피 스코어링
                  선택 후 → dailyNutrition 누적
    ↓
MealPlan 엔티티 반환
```

---

## 건강 조건 처리 원칙 (핵심)

> **질병 상태는 타협 없는 하드 필터입니다.**
> 소프트 보정치(-0.3 페널티 등)가 아니라,
> 당일 누적 영양소 + 후보 레시피를 더했을 때
> 일일 상한선을 **1mg/g이라도 초과하면 무조건 제외**합니다.

### 질병별 일일 절대 상한선 (DB 관리)

제한 수치는 코드에 하드코딩되지 않으며, `disease_nutrient_limits` 테이블에서 읽어옵니다.
기본 시드 데이터:

| 질병 | 영양소 | 일일 상한 | 근거 |
|------|--------|----------|------|
| 고혈압 (hypertension) | 나트륨 | 2000 mg | WHO 권장 |
| 당뇨 (diabetes) | 당류 | 25 g | WHO 첨가당 5%/2000kcal |
| 당뇨 (diabetes) | 탄수화물 | 150 g | 저탄수 상한 |
| 고지혈증 (hyperlipidemia) | 포화지방 | 15 g | AHA 7%/2000kcal |
| 고지혈증 (hyperlipidemia) | 콜레스테롤 | 200 mg | AHA 권장 |
| 신장 질환 (kidney_disease) | 단백질 | 50 g | CKD 0.6~0.8g/kg |
| 신장 질환 (kidney_disease) | 칼륨 | 2000 mg | CKD 칼륨 제한 |

> 빈혈(anemia)은 최솟값 요건(철분 충분 섭취)이므로 하드 필터 대신
> `healthScore` 소프트 보정(+0.2 / -0.2)으로만 유도합니다.

---

## [A] 주요리 선택 — 7단계 파이프라인

### 1단계: RecommendRecipes 필터링 + 스코어링

후보 풀 최대 50개를 뽑으며, 내부적으로 5단계 필터를 순서대로 적용합니다.

| 순서 | 필터 | 설명 |
|------|------|------|
| 1 | **Meal Type** | `recipe.mealTypes.contains(mealType)` |
| 2 | **알레르기** | 재료명 키워드 매칭 (dairy, gluten, nuts, eggs 등 10종) |
| 3 | **식이 선호도** | vegetarian / vegan / halal / low_carb / low_sodium / low_fat / high_protein / gluten_free |
| 4 | **건강 제한** | `HealthRestriction.maxDailyValue` 초과 레시피 안전망 제거 |
| 5 | **fridgeOnly** | 필수 재료 전부 냉장고에 있어야 통과 (fridgeMaximize 모드 시 활성) |

필터 통과 후 3가지 점수 계산:

```
RecipeScore {
  nutritionTier:  0~3    (낮을수록 우수, 1차 정렬 키)
  healthScore:  0.0~1.0  (높을수록 우수, 2차 정렬 키)
  matchingScore: 0.0~1.0 (냉장고 매칭률,  3차 정렬 키)
}
```

---

#### NutritionTier 계산

1인분 목표 = 일일 목표 ÷ 3, 허용 범위 = 60% ~ 140%

```
5개 영양소 (칼로리·탄수화물·단백질·지방·식이섬유) 범위 통과 수
  → 5개 : Tier 0 (완벽)
  → 3~4개: Tier 1 (우수)
  → 1~2개: Tier 2 (보통)
  → 0개  : Tier 3 (부족)
```

일일 목표는 **Mifflin-St Jeor TDEE**(키/몸무게 입력 시)로 개인화, 없으면 고정값(2000 kcal 기준) 사용.

---

#### HealthScore 계산

기본 1.0 시작. **빈혈(anemia)만** 소프트 보정을 적용하며, 나머지 질병은 단계 1.5의 하드 필터가 담당합니다.

| 건강 조건 | 페널티 | 보너스 |
|----------|--------|--------|
| 빈혈 (anemia) | 철분 < 2mg → -0.2 | 철분 > 4mg → +0.2 |
| 고혈압·당뇨·고지혈·신장 | ~~소프트 보정 없음~~ | 단계 1.5 하드 필터 처리 |

---

#### MatchingScore 계산

```
필수 재료 매칭률 × 0.6  +  선택 재료 매칭률 × 0.4
(해당 구간 재료가 없으면 만점 처리)
```

---

### 2단계: expiringFirst 모드 보정

`expiringIngredientIds`(3일 내 만료 재료)를 사용하는 레시피에 `matchingScore +0.3` 보너스 부여.

---

### 3단계: 하드 제외 (다양성 보장)

```
제외 대상:
  ① 당일 다른 끼니에서 이미 선택된 레시피 (todayUsed)
  ② 같은 끼니에서 최근 7회 사용한 레시피 (hardExcludeWindow)

후보 3개 미만 시 완화:
  7일 → 3일 (softExcludeWindow)
  여전히 없으면: 전체 후보 사용 (최후 fallback)
```

---

### 단계 1.5: 일일 영양 예산 하드 필터 ★ (신규)

> 하드 제외 직후, nutritionGreen 필터 이전에 적용합니다.

```
오늘 누적치 (dailyNutrition[dateKey]) + 후보 레시피 영양소
  > diseaseNutrientLimits[condition][nutrientKey]  →  무조건 제외

예시 (고혈압, 오늘 나트륨 1600mg 이미 섭취 시):
  레시피 나트륨 500mg → 1600 + 500 = 2100 > 2000  →  제외
  레시피 나트륨 300mg → 1600 + 300 = 1900 ≤ 2000  →  통과

한도 내 후보가 없으면:
  → 경고 로그 출력 후 한도 완화 (레시피 부족 케이스 대비)

HealthRestriction (사용자 정의 제한)도 동일하게 누적 체크
```

**diseaseNutrientLimits는 `disease_nutrient_limits` DB 테이블에서 로드**하므로,
앱 재빌드 없이 테이블 데이터만 수정하면 수치를 변경할 수 있습니다.

---

### 4단계: nutritionGreen 모드 필터 (기본값)

```
Tier ≤ 1 후보만 유지
  → 없으면 Tier ≤ 2로 완화
```

> `nutritionGreen`이 **기본 모드**입니다. 사용자가 원하면 다른 모드로 변경 가능합니다.

---

### 5단계: Tier 허용 범위 축소

```
bestTier      = 후보 중 최소 tier
topCandidates = tier ≤ bestTier + 1  (tierTolerance = 1)
```

영양 품질이 낮은 레시피는 냉장고 재료가 아무리 잘 맞아도 탈락.

---

### 6단계: 랜덤 노이즈 + 최종 정렬

```
matchingScore에 ±18% 랜덤 노이즈 추가 (결정론적 반복 방지)

정렬 기준:
  [nutritionGreen / balanced / expiringFirst]
    → tier ASC → healthScore DESC → matchingScore DESC

  [budgetFirst]
    → 100원 이상 차이 시 비용 우선
    → 이후 동일 기준 적용

→ 1위 레시피 선택, dishRole='main' 엔트리 생성
→ dailyNutrition[dateKey]에 선택 레시피 영양소 누적
```

---

## [B] 반찬 선택 — 2단계 (끼니당 sideCount번 반복, 최소 1개)

### 1단계: 남은음식(FridgeLeftover) 우선 배치

유통기한 임박순 정렬 → 남은 슬롯 수만큼 순서대로 배치.

```dart
MealPlanEntry(
  leftoverItemId: lo.id,  // 남은음식 참조
  dishRole: 'side',
)
```

> 남은음식은 영양 정보가 불완전(칼로리·단백질·탄수화물·지방만 존재)하므로
> 일일 예산 필터 대상에서 제외됩니다.

---

### 2단계: 레시피 반찬 스코어링

**후보 풀 결정:**

```
sideRecipes (카테고리: 반찬 / 무침·나물 / 전·부침 / 샐러드)
  → 있으면 우선 사용
  → 없으면 비간식 레시피 전체 폴백 (빵 / 음료 / 떡·과자 제외)
```

**하드 제외:**

```
최근 7회 사용 반찬 + 당일 선택된 반찬 + 당일 주요리(todayUsed) → 중복 방지
완화: 최근 반찬 제외 해제 (당일 중복 방지는 유지)
```

**일일 예산 하드 필터 (신규):**

```
주요리와 동일하게 diseaseNutrientLimits 기준으로 필터링
한도 내 후보 없으면 → 경고 로그 후 한도 완화
```

**스코어링:**

```
RecommendRecipes 실행 (limit=20, fridgeOnly=false 고정)
  → ±18% 노이즈 + tier / healthScore / matchingScore 정렬
  → 1위 선택, dishRole='side' 엔트리 생성
  → dailyNutrition[dateKey]에 선택 레시피 영양소 누적

스코어링 결과 없으면 → shuffle() fallback
```

> **반찬은 fridgeMaximize 모드에서도 fridgeOnly 제약을 받지 않습니다.**

---

## 일일 영양 누적 추적 (dailyNutrition)

```
구조: Map<날짜키, Map<영양소키, 누적값>>
예시: { '2026-02-21': { 'sodium': 1600.0, 'sugar': 18.0, ... } }

추적 영양소 (11개):
  sodium, sugar, saturatedFat, cholesterol,
  protein, potassium, carbohydrates, fat,
  calories, fiber, iron

누적 시점:
  - 주요리 선택 직후
  - 반찬(레시피) 선택 직후
  - 날짜가 바뀌면 새 키로 자동 분리 (초기화 없음)
```

---

## 모드별 동작 요약

| 모드 | 기본값 | 핵심 변화 |
|------|:------:|----------|
| `nutritionGreen` | **✓ 기본** | Tier ≤ 1 필터 (완화 시 Tier ≤ 2) |
| `balanced` | | 영양·냉장고 균형 (Tier 필터 없음) |
| `fridgeMaximize` | | 주요리 fridgeOnly=true 적용 |
| `expiringFirst` | | 임박 재료 사용 레시피 matchingScore +0.3 |
| `budgetFirst` | | 100원 이상 차이 시 비용 우선 정렬 |

> 건강 조건 하드 필터(일일 예산)는 **모든 모드에서 항상 적용**됩니다.

---

## 상태 추적 변수

| 변수 | 범위 | 역할 |
|------|------|------|
| `recentByMealType` | 끼니별 최근 14개 | 주요리 하드 제외용 |
| `sideRecentByMealType` | 끼니별 최근 14개 | 반찬 하드 제외용 |
| `todayUsed` | 당일 (날짜 변경 시 초기화) | 교차 끼니 + 반찬 중복 방지 |
| `dailyNutrition` | 날짜별 영구 누적 | 일일 예산 하드 필터 기준값 |

---

## 주요 상수

| 상수 | 값 | 의미 |
|------|----|------|
| `_hardExcludeWindow` | 7 | 끼니별 하드 제외 범위 (일) |
| `_softExcludeWindow` | 3 | 완화 시 제외 범위 (일) |
| `_tierTolerance` | 1 | 최고 tier + 허용 오차 |
| `_noiseMagnitude` | ±0.18 | matchingScore 노이즈 크기 |
| `_candidatePoolSize` | 50 | RecommendRecipes 초기 후보 수 |

---

## 카테고리 분류 기준

| 구분 | 카테고리 |
|------|----------|
| **반찬 (sideCategories)** | 반찬, 무침/나물, 전/부침, 샐러드 |
| **간식 (dessertCategories)** | 빵, 음료, 떡/과자 |
| **주요리** | 위 두 그룹에 속하지 않는 모든 카테고리 |

---

## 레시피 로딩 구조 (2026-03-09 개정)

### 알고리즘 입력용 (전체 로드)

추천·식단 생성 알고리즘은 `watchAll()` 스트림으로 **전체 레시피**를 받습니다.
필터 없이 모든 레시피를 메모리에 올리고, 이후 파이프라인에서 선별·스코어링합니다.

```
recipesProvider (watchAll 스트림)
  → RecommendRecipes.execute(allRecipes, ...)  ← 추천 화면
  → GenerateMealPlan.execute(recipes, ...)     ← 식단 생성
```

### 목록 화면용 (페이지 로드)

레시피 목록 화면(`RecipeListScreen`)은 `RecipePageNotifier`로 **페이지 단위** 로드합니다.
알고리즘에는 영향 없으며, 목록 탐색 성능 개선 목적입니다.

```
RecipePageNotifier
  ├─ getPageFiltered(limit=20, offset, searchQuery, category, mealType)  ← DB 필터
  ├─ 태그 필터 / 정렬  ← 메모리
  └─ Future.wait([_loadDetails(r) ...])  ← 페이지 내 영양 계산 병렬 처리
```

---

## 영양소 데이터 출처 전략 (2026-03-09 개정)

알고리즘의 NutritionTier 계산은 `recipe.nutritionInfo`에 의존합니다.
데이터 출처는 레시피 종류에 따라 다릅니다.

| 레시피 종류 | 영양소 출처 | 저장 여부 |
|---|---|---|
| **유저 생성 레시피** (`isUserCreated=true`) | 등록/수정 시점에 재료 기반 클라이언트 계산 | **DB 영구 저장** (`nutrition_info_table`) |
| 수동 입력 (`nutritionInfo != null`) | 유저 직접 입력값 | DB 저장 |
| **시드 레시피** (`isUserCreated=false`) | 브라우징 시 런타임 계산 (`_computeNutritionFromIngredients`) | **저장 안 함** (향후 서버 자원 절약) |

### 유저 레시피 영양소 저장 흐름

```
addRecipe() / updateRecipe() 호출
  └─ isUserCreated=true, nutritionInfo=null
       ↓
  _computeAndSaveNutrition(recipeId, servings, insert/upsert)
       ↓
  getRecipeWithDetails()  ← 재료 영양 데이터 패치
       ↓
  _computeNutritionFromIngredients()  ← 단위 변환 + 100g 기준 계산
       ↓
  insertNutritionInfo() / upsertNutritionInfo()
       ↓
  이후 로딩: DB에서 직접 조회 (런타임 계산 없음)
```

> **영향**: 유저 레시피는 등록 직후부터 NutritionTier 계산이 정확하게 동작합니다.
> 시드 레시피는 기존과 동일하게 런타임 계산 후 Tier 산정합니다.

---

## 데이터 소스 구조

```
DB 테이블                         코드 내 역할
─────────────────────────────────────────────────────
disease_nutrient_limits     →  _isWithinDailyBudget() 판단 기준
  (diseaseKey, nutrientKey,        (하드코딩 제거됨)
   maxValue, unit)

health_restrictions         →  사용자 정의 영양소 제한
  (nutrientKey, maxValue,          (일일 누적 체크 동일 적용)
   isEnabled, reason)

health_profiles             →  healthConditions (질병 키 목록)
  healthConditions: List<String>   dietaryPreferences, allergies

nutrition_info              →  레시피 1인분 영양소
  (recipeId, calories, ...)        유저 레시피: DB 저장 (등록 시 계산)
                                   시드 레시피: 런타임 계산 (DB 없음)
```

---

## 향후 알고리즘 개선 계획

> 현재 알고리즘은 **끼니 단위** 영양 Tier 평가입니다.
> 아래 개선안은 **하루 전체 조합**의 영양 총합을 목표로 하는 방식으로의 전환을 목표로 합니다.

### Phase 1 — 탐색 구조 개선

**조합 폭발 방지 (빔 서치)**

현재 구조는 끼니별로 독립적으로 레시피를 선택합니다.
개선안: 끼니 유형별로 상위 K개 후보만 유지하고, 조합 레벨에서 일일 영양 총합을 평가합니다.

```
① 끼니 유형별 후보 풀 분리 (아침/점심/저녁/간식)
② 각 끼니 독립 최적 후보 상위 K개 선발 (빔 서치, O(n) → O(K))
③ 끼니 조합 레벨에서 일일 총합 평가 (O(K³))
```

### Phase 2 — 조합 평가 기준 확장

**당일 ConsumptionLog 잔여 영양 반영**

오늘 이미 섭취한 양(`ConsumptionLog`)을 기반으로 남은 끼니의 영양 목표를 동적으로 재산정합니다.

```
잔여 영양 목표 = 일일 목표 - sum(오늘 ConsumptionLog 영양소)
              ↓
남은 끼니 추천 시 이 잔여 목표로 NutritionTier 산정
```

**끼니별 조리 시간 제약**

| 끼니 | 권장 상한 |
|---|---|
| 아침 (breakfast) | 20분 이내 |
| 점심 (lunch) | 30분 이내 |
| 저녁 (dinner) | 제한 없음 |

**FridgeLeftover 통합 강화**

이미 조리된 남은 반찬(`FridgeLeftover`)은 영양 총합 계산에도 포함하여
냉장고 재료 사용률 산정 시 정확한 기준값을 제공합니다.

### Phase 3 — 최적화 기준 추가

**재료 연속성 점수 (Ingredient Continuity)**

여러 끼니/날짜에 걸쳐 동일 재료를 사용하는 레시피 조합을 선호합니다.
새로 구입할 재료 종류를 최소화하여 장보기 효율을 높입니다.

```
continuityScore = (조합 내 중복 재료 수) / (조합 전체 재료 종류 수)
→ matchingScore와 가중 합산 또는 별도 4차 정렬 키로 사용
```

**실구매 비용 기반 예산 필터**

현재 `budgetFirst` 모드는 레시피 단위 총 재료비를 사용합니다.
개선안: 냉장고에 **없는** 재료만 구매 비용으로 계산합니다.

```
실구매 비용 = sum(냉장고에 없는 재료의 estimatedCost)
           ≠ 레시피 전체 재료비 합계
```

**다양성 강제 (7일 이력)**

현재 `recentByMealType`(14개 이력)이 있으나, 조합 기반 알고리즘에서도 동일하게 적용합니다.
주간 플랜 단위에서는 같은 레시피가 3일 이상 연속 등장하지 않도록 제한합니다.

### Phase 4 — 고도화 (선택)

| 항목 | 내용 |
|---|---|
| 주간 목표 보정 | 이번 주 평균 영양 이력 (`NutritionReport`) 기반으로 다음 추천 가중치 조정 |
| 한국식 밥상 템플릿 | 밥+국+메인반찬+부반찬 구조를 조합 템플릿으로 명시 |
| 계절/날씨 반영 | 날짜 기반 계절 재료 우선도 조정 |

---

## 변경 이력

| 날짜 | 내용 |
|------|------|
| 2026-02-21 | 최초 작성 — GenerateMealPlan 알고리즘 전체 문서화, 질병별 하드 필터, 일일 예산 누적 추적, 모드별 동작 |
| 2026-03-09 | 레시피 로딩 구조 추가 (알고리즘 입력용 watchAll vs 목록용 페이지 로드 구분) |
| 2026-03-09 | 영양소 데이터 출처 전략 추가 (유저 레시피 DB 영구 저장 vs 시드 런타임 계산) |
| 2026-03-09 | 향후 알고리즘 개선 계획 추가 (Phase 1~4: 빔 서치, ConsumptionLog 연동, 재료 연속성, 실구매 비용, 한국식 밥상 구조) |
