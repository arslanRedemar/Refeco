# 기능 요구사항 폼 — 식단 플랜 관리

---

## 기능명
식단 플랜 관리 (Meal Plan)

## 기능 설명
기간별 식단 플랜을 자동 생성·조회·삭제하는 기능.
냉장고 재료, 건강 프로필, 선호 식사 유형을 종합해 AI 없이 규칙 기반으로 플랜을 자동 구성한다.
플랜은 날짜별·식사 유형별 레시피 항목(MealPlanEntry)으로 구성된다.

---

## 데이터 모델

### MealPlan
| 필드 | 타입 | 기본값 | 설명 |
|------|------|--------|------|
| id | String (UUID) | - | 고유 식별자 |
| name | String | - | 플랜 이름 |
| startDate | DateTime | - | 시작일 |
| endDate | DateTime | - | 종료일 |
| notes | String? | null | 메모 |
| isActive | bool | `true` | 활성 여부 |
| createdAt | DateTime | - | 생성일 |
| entries | List\<MealPlanEntry\> | `[]` | 식사 항목 목록 |

### MealPlanEntry
| 필드 | 타입 | 기본값 | 설명 |
|------|------|--------|------|
| id | String (UUID) | - | 고유 식별자 |
| mealPlanId | String | - | 부모 플랜 ID |
| recipeId | String | - | 연결 레시피 ID |
| date | DateTime | - | 식사 날짜 |
| mealType | String | - | 식사 유형 (breakfast/lunch/dinner/snack) |
| servings | int | `1` | 인분 수 |
| notes | String? | null | 메모 |
| recipeName | String? | null | 조인된 레시피명 또는 남은음식명 캐시 |
| recipeCalories | double? | null | 조인된 레시피 칼로리 (1인분 기준) |
| dishRole | String? | null | 끼니 내 역할: `'main'`/`'side'`/`'dessert'`. null은 주요리 취급. (v10→v11 추가) |
| leftoverItemId | String? | null | 남은음식·반찬 항목 ID. 설정 시 레시피가 아닌 FridgeLeftover 기반 entry. (v11→v12 추가) |
| gramQuantity | double? | null | 사용자가 직접 입력한 gram 양. 설정 시 gram 모드로 칼로리 계산. (v13→v14 추가) |
| gramsPerServing | double? | null | 레시피 재료 합산으로 계산된 1인분 gram 수. gram 모드 칼로리 비율 산출에 사용. (v13→v14 추가) |

#### MealPlanEntry 계산 프로퍼티
| getter | 설명 |
|--------|------|
| `isLeftover` | `leftoverItemId != null` — 남은음식 항목 여부 |
| `isGramMode` | `gramQuantity != null` — gram 기반 양 조절 모드 활성 여부 |
| `effectiveCalories` | gram 모드: `recipeCalories * (gramQuantity / gramsPerServing)`, 인분 모드: `recipeCalories * servings`. `recipeCalories`가 null이면 null 반환. |
| `dishRoleLabel` | `'주요리'`/`'반찬'`/`'간식'`/`''` |
| `mealTypeLabel` | `'아침'`/`'점심'`/`'저녁'`/`'간식'` |

---

## CRUD 정의

| 구분 | 화면/액션 | 설명 |
|------|-----------|------|
| CREATE | 플랜 생성 화면 (`/meal-plan/generate`) | 이름·기간·식사 유형 선택 후 자동 생성 |
| CREATE | 날짜별 바텀시트 → 식사 추가 | 식사 유형 선택(AlertDialog) → 레시피 검색 BottomSheet → 새 MealPlanEntry 생성 |
| READ | 식단 플랜 목록 (`/meal-plan`) | 전체 플랜 스트림 조회. 날짜 범위·끼니 수 표시 |
| READ | 식단 플랜 상세 (`/meal-plan/:planId`) | 날짜별 카드 목록. 날짜 헤더 탭 → `_DayNutritionSheet` 오픈 |
| READ | **날짜별 영양 바텀시트 (`_DayNutritionSheet`)** | 해당 날짜 전체 영양소 합산 + 목표 대비 달성률 시각화 + 식사 목록(추가·삭제·교체·인분수정) |
| READ | 오늘 영양 조회 (대시보드 연동) | 오늘 날짜 항목의 레시피 영양소 합산 |
| UPDATE | 바텀시트 내 entry 팝업 메뉴 → 양 수정 (인분) | 식사 항목 인분(servings) 수정 (1~10 범위, AlertDialog) |
| UPDATE | 바텀시트 내 entry 팝업 메뉴 → 양 수정 (gram) | gram 직접 입력 AlertDialog → `updateEntryGrams()` 호출. 현재 gram 값 또는 gramsPerServing을 기본값으로 제안. |
| UPDATE | 바텀시트 내 entry 팝업 메뉴 → 레시피 교체 | 레시피 검색 BottomSheet에서 검색 후 선택 → entry 교체 |
| UPDATE | 목록 팝업 메뉴 → 이름 수정 | 플랜 이름 변경 (TextFormField AlertDialog) |
| UPDATE | 목록 팝업 메뉴 → 비활성화/활성화 | 플랜 isActive 토글 (비활성 시 50% Opacity) |
| DELETE | 바텀시트 내 entry → 삭제 버튼 | 식사 항목 단건 삭제 (확인 다이얼로그) |
| DELETE | 목록 팝업 메뉴 | 플랜 전체 삭제 |

---

## 인터페이스 문구

| 위치 | 문구 | 수정 가능 여부 |
|------|------|---------------|
| 목록 빈 상태 | `식단 플랜이 없습니다.` | ✅ 수정 가능 |
| 빈 상태 생성 버튼 | `플랜 자동 생성` | ✅ 수정 가능 |
| FAB 버튼 | `플랜 생성` | ✅ 수정 가능 |
| 목록 날짜 범위 | `{MM.dd} - {MM.dd} · {N}일` | ✅ 수정 가능 |
| 목록 끼니 수 | `총 {N}끼` | ✅ 수정 가능 |
| 팝업 메뉴 - 삭제 | `삭제` | ✅ 수정 가능 |
| 상세 날짜 헤더 (탭 가능 안내) | `{M월 d일 (요일)} — 탭하여 영양 상세 보기` | ✅ 수정 가능 |
| 식사 항목 서브타이틀 | `{식사유형} · {칼로리} kcal` | ✅ 수정 가능 |
| 로딩 오류 | `오류: {error}` | ✅ 수정 가능 |
| 플랜 생성 완료 | `식단 플랜이 생성되었습니다.` | ✅ 수정 가능 |
| 플랜 삭제 확인 | `플랜을 삭제하시겠습니까?` | ✅ 수정 가능 |
| 이름 수정 다이얼로그 제목 | `플랜 이름 수정` | ✅ 수정 가능 |
| 인분 수정 다이얼로그 제목 | `인분 수정` | ✅ 수정 가능 |
| 인분 수정 성공 | `인분 수가 수정되었습니다.` | ✅ 수정 가능 |
| gram 수정 다이얼로그 제목 | `gram 수정` | ✅ 수정 가능 |
| gram 수정 성공 | `gram이 수정되었습니다.` | ✅ 수정 가능 |
| 팝업 메뉴 - 양 수정 (인분) | `양 수정 (인분)` | ✅ 수정 가능 |
| 팝업 메뉴 - 양 수정 (gram) | `양 수정 (gram)` | ✅ 수정 가능 |
| 클립보드 복사 완료 | `클립보드에 복사되었습니다.` | ✅ 수정 가능 |
| 상세 AppBar 복사 툴팁 | `클립보드에 복사` | ✅ 수정 가능 |
| 팝업 메뉴 - 레시피 교체 | `레시피 교체` | ✅ 수정 가능 |
| 레시피 검색 시트 제목 | `레시피 검색` | ✅ 수정 가능 |
| 레시피 검색 힌트 | `레시피 이름으로 검색...` | ✅ 수정 가능 |
| 레시피 검색 결과 없음 | `검색 결과가 없습니다.` | ✅ 수정 가능 |
| 레시피 교체 성공 | `레시피가 변경되었습니다.` | ✅ 수정 가능 |
| **바텀시트 제목** | `{M월 d일} 식단` | ✅ 수정 가능 |
| **식사 추가 버튼** | `+ 식사 추가` | ✅ 수정 가능 |
| **식사 유형 선택 다이얼로그 제목** | `식사 유형 선택` | ✅ 수정 가능 |
| **식사 항목 추가 성공** | `식사 항목이 추가되었습니다.` | ✅ 수정 가능 |
| **식사 항목 삭제 확인** | `이 식사 항목을 삭제하시겠습니까?` | ✅ 수정 가능 |
| **식사 항목 삭제 성공** | `식사 항목이 삭제되었습니다.` | ✅ 수정 가능 |
| **영양 섹션 제목** | `오늘의 영양 섭취` | ✅ 수정 가능 |
| **영양 목표 없음 안내** | `건강 프로필을 설정하면 목표 대비 달성률을 확인할 수 있어요.` | ✅ 수정 가능 |
| **식사 없음 안내** | `이 날 식사 항목이 없습니다.` | ✅ 수정 가능 |

---

## 화면 목록

| 화면명 | 경로 | 설명 |
|--------|------|------|
| MealPlanScreen | `/meal-plan` | 전체 플랜 목록 |
| GeneratePlanScreen | `/meal-plan/generate` | 플랜 자동 생성 설정 폼 |
| MealPlanDetailScreen | `/meal-plan/:planId` | 날짜별 카드 목록. 날짜 헤더 탭 → `_DayNutritionSheet` 오픈 |
| **_DayNutritionSheet** | (BottomSheet) | 날짜별 영양 상세 + 식사 목록 + 추가·삭제·교체 |

---

## 자동 생성 알고리즘 (GenerateMealPlan UseCase)

### PlanGenerationMode

```dart
enum PlanGenerationMode {
  balanced,         // 기본 균형 — 영양·냉장고 재료를 균형있게 고려
  fridgeMaximize,   // 냉장고 재료 최대 활용 — fridgeOnly=true로 처리
  expiringFirst,    // 유통기한 임박 재료 우선 — 3일 내 만료 재료 사용 레시피 matchingScore +0.3
  budgetFirst,      // 가격 절약 — 예상 비용이 낮은 레시피 우선 정렬
  nutritionGreen,   // 영양소 올 그린 — nutritionTier <= 1인 레시피만 선택 (없으면 tier <= 2 폴백)
}
```

### 입력 파라미터 (GenerateMealPlanParams)

| 파라미터 | 타입 | 기본값 | 설명 |
|---------|------|--------|------|
| `planName` | String | - | 플랜 이름 |
| `startDate` / `endDate` | DateTime | - | 기간 |
| `mealTypes` | List\<String\> | - | 포함할 식사 유형 목록 |
| `sideCount` | int | `2` | 끼니당 반찬 수 |
| `allRecipes` | List\<Recipe\> | - | 전체 레시피 목록 |
| `fridgeItems` | List\<FridgeItem\> | `[]` | 냉장고 재료 목록 |
| `healthProfile` | HealthProfile? | null | 건강 프로필 |
| `healthRestrictions` | List | `[]` | 영양 제한 목록 |
| `fridgeOnly` | bool | `false` | 냉장고 재료만 사용 (fridgeMaximize 시 true) |
| `mode` | PlanGenerationMode | `balanced` | 생성 우선순위 모드 |
| `expiringIngredientIds` | Set\<String\> | `{}` | 3일 내 만료 재료 ID 집합 (expiringFirst 모드에서 사용) |
| `recipeCostsMap` | Map\<String, double\> | `{}` | recipeId → 예상 비용 (budgetFirst 모드에서 사용) |
| `requiredTags` | List\<String\> | `[]` | 모든 레시피에 반드시 포함되어야 할 태그 (식이 필터) |

### 알고리즘 단계

1. `requiredTags` 사전 필터 — `allRecipes`에서 requiredTags를 모두 포함하는 레시피만 후보로
2. `fridgeMaximize` 모드 → `fridgeOnly=true` 처리
3. 날짜·끼니 순회 (startDate ~ endDate)
4. 끼니별 `RecommendRecipes` 호출 (limit=20, 식이 필터 적용된 레시피 대상)
5. **당일 중복 방지 (hard exclude)** — 같은 날짜 이미 배정된 레시피 candidates에서 완전 제외 (폴백: 빈 경우 전체 후보 사용)
6. 다양성 패널티 — 최근 7번 내 사용된 레시피에 최대 0.3점 감점
7. **모드별 후처리:**
   - `expiringFirst`: expiringIngredientIds의 재료를 사용하는 레시피 matchingScore +0.3
   - `nutritionGreen`: tier≤1 후보 우선, 없으면 tier≤2 폴백
   - `budgetFirst`: 100원 이상 차이 시 비용 낮은 순으로 우선 정렬
8. 점수 재정렬 후 최고 점수 레시피 배정

---

## 상태 관리 (Riverpod)

| Provider | 타입 | 설명 |
|----------|------|------|
| `mealPlansProvider` | `Stream<List<MealPlan>>` | 전체 플랜 스트림 |
| `mealPlanByIdProvider(id)` | `Future<MealPlan?>` | ID로 단일 플랜 조회 |
| `todayNutritionProvider` | `Future<NutritionReport?>` | 오늘 식사 항목 영양소 합산. gram 모드 entry는 gramQuantity/gramsPerServing 비율 적용. |
| `weeklyMealSummaryProvider` | `WeeklyMealSummary` | 이번 주 식단 이행률 (Derived) |
| `mealPlanNotifierProvider` | `MealPlanNotifier` | 생성·삭제·이름변경·활성화·인분수정·레시피교체·항목추가·항목삭제·**gram수정** |
| `mealPlanDayEvaluationProvider(date)` | `Future<DayNutritionEvaluation>` | 해당 날짜 식단의 건강 제한 기준 준수 여부 평가 (meal_plan_evaluation_providers.dart) |
| `allRecipesCostMapProvider` | `Future<Map<String, double>>` | 전체 레시피 비용 맵 (`recipeId → 예상 비용`) — budgetFirst 모드에서 사용 (budget_providers.dart) |

## 화면 구성

### GeneratePlanScreen (플랜 생성)
- 플랜 이름 TextFormField
- 기간 설정 카드: 시작일 / 종료일 DatePicker + 총 일수 표시
- 끼니 선택 카드: 아침/점심/저녁/간식 FilterChip (다중선택)
- 반찬 수 카드: SegmentedButton (0~3개)
- **고급 설정 Card (신규)** — ListTile 탭으로 펼치기/접기 (`_showAdvanced`)
  - **생성 우선순위** RadioListTile 5개: 기본 균형 / 냉장고 재료 최대 활용 / 유통기한 임박 재료 우선 / 가격 절약 / 영양소 올 그린
  - **식이 필터** FilterChip 8개 (다중선택): 채식·비건·할랄·저염식·고단백·저칼로리·저지방·글루텐프리
- 생성 버튼 `FilledButton.icon` — 로딩 중 `CircularProgressIndicator`

### MealPlanScreen (목록)
- 비활성 플랜: 50% Opacity로 시각적 구분
- 팝업 메뉴: 삭제(확인 다이얼로그) / 이름 수정(AlertDialog) / 비활성화·활성화 토글

### MealPlanDetailScreen (상세) — **변경**
- AppBar actions: 클립보드 복사 IconButton
- 날짜 카드: 날짜 헤더(탭 가능) + kcal 합계 + 식사 항목 미리보기
- **날짜 헤더 탭 → `_DayNutritionSheet` 오픈**
- 날짜 카드 전체 탭 가능(InkWell) + trailing 화살표 아이콘으로 탭 가능함을 암시

### _DayNutritionSheet (BottomSheet) — **신규**
`showModalBottomSheet`로 표시. `DraggableScrollableSheet`로 높이 조절 가능.

**구성 (위→아래):**
```
[헤더] {M월 d일} 식단  ──────────────  [닫기 ×]

[영양 섭취 현황 카드] ────────────────────────
  칼로리   NNN / NNN kcal   ████████░░ 80%
  탄수화물  NNN / NNN g      ██████░░░░ 60%
  단백질    NN / NN g        ████░░░░░░ 40%
  지방      NN / NN g        ██████████100%+
  식이섬유  NN / NN g        ████████░░ 80%
  나트륨    NNN / NNN mg     ████░░░░░░ 40%
  (건강 프로필 없을 경우: 목표 없음 안내 Text)

[건강 제한 기준 카드] ── (활성 제한이 있을 때만 표시)
  ⚠️ 건강 제한 기준          [2개 초과]
  ─────────────────────────────────────
  ⚠️ 나트륨  2500 / 1500 mg  ████████████ 167%
  ✅ 당류    30 / 50 g        ████████░░░░ 60%

[식사 목록] ─────────────────────────────────
  🌅 아침  레시피명   NNN kcal · N인분 (또는 NNNg)  [⋮]
  ☁️ 점심  레시피명   NNN kcal · N인분 (또는 NNNg)  [⋮]
  🌙 저녁  레시피명   NNN kcal · N인분 (또는 NNNg)  [⋮]
  (항목 없으면 "이 날 식사 항목이 없습니다." 표시)

[푸터]
  [+ 식사 추가]  ← OutlinedButton, 전체 너비
```

**식사 항목 팝업 메뉴 (`[⋮]`):**
- 양 수정 (인분) → `_showServingsDialog` (1~10 범위 스테퍼 AlertDialog)
- 양 수정 (gram) → `_showGramDialog` (숫자 입력 TextField AlertDialog, 현재 gram 또는 gramsPerServing 기본값 제안)
- 레시피 교체 → `_RecipeSearchSheet` (addMode=false, leftover entry에는 미표시)
- 삭제 → 확인 다이얼로그 → `MealPlanNotifier.deleteEntry`

**식사 추가 흐름:**
```
[+ 식사 추가] 탭
  → 식사 유형 선택 AlertDialog (아침/점심/저녁/간식)
  → _RecipeSearchSheet (addMode=true, date, mealType 전달)
  → 레시피 선택 → MealPlanNotifier.addEntry(planId, date, mealType, recipeId)
  → 바텀시트 내 목록 즉시 갱신
```

**영양 계산 방식:**
- `nutritionByDateProvider(date)` 기존 provider 재사용 (nutrition_providers.dart)
  - 해당 날짜 모든 MealPlanEntry의 레시피 영양소 합산
  - gram 모드 entry: `gramQuantity / gramsPerServing` 비율을 모든 영양소에 적용
  - 인분 모드 entry: `servings` 배수를 모든 영양소에 적용
- `effectiveGoalsProvider` 재사용 (목표값)
- `mealPlanDayEvaluationProvider(date)` — 건강 제한 기준 준수 여부 평가
  - `allRestrictionsProvider`의 활성 제한 기준과 실제 섭취량 비교
  - `NutrientLimitResult` (actual/limit/ratio/isOver) 목록 반환
  - 초과 항목이 있으면 날짜 카드 헤더에 🟡 warning 배지 표시
- Provider watch → 항목 추가/삭제/교체/인분수정/gram수정 즉시 반영

### _RecipeSearchSheet — **확장** (addMode 파라미터 추가)
- `addMode: false` (기존): 교체 → `MealPlanNotifier.updateEntryRecipe`
- `addMode: true` (신규): 추가 → `MealPlanNotifier.addEntry`

**DB 추가 필요:**
- `meal_plan_dao.dart`:
  - `insertEntry(MealPlanEntriesCompanion entry)` 추가
  - `deleteEntry(String entryId)` 추가
- `meal_plan_repository_impl.dart`: 동일 메서드 추가 (로깅 포함)
- `MealPlanNotifier`:
  - `addEntry(String planId, DateTime date, String mealType, String recipeId)` 추가
  - `deleteEntry(String planId, String entryId)` 추가

---

## WeeklyMealSummary (Presentation 모델)

`meal_plan_providers.dart`에 정의된 presentation-layer 전용 모델.

| 필드 | 타입 | 설명 |
|------|------|------|
| `daysWithMeals` | int | 이번 주 식사 기록이 있는 날 수 (0~7) |
| `totalDays` | int | 항상 7 |
| `dailyStatus` | List\<bool\> | 인덱스 0=월 ~ 6=일, 해당일 이행 여부 |

`weeklyMealSummaryProvider`: `mealPlansProvider`를 watch하여 이번 주 월~일 각 날짜에 entry가 있는지 판단. 대시보드 주간 요약 카드에서 사용.

---

## 식사 유형 아이콘

| 유형 | 아이콘 | 라벨 |
|------|--------|------|
| breakfast | `wb_sunny_outlined` | 아침 |
| lunch | `wb_cloudy_outlined` | 점심 |
| dinner | `nights_stay_outlined` | 저녁 |
| snack | `coffee_outlined` | 간식 |

---

## 구현 이력

| 날짜 | 내용 |
|------|------|
| 초기 | MealPlanScreen, GeneratePlanScreen, MealPlanDetailScreen 기본 CRUD |
| 초기 | `GenerateMealPlan` UseCase — 날짜·끼니 순회 + RecommendRecipes 연동 + 다양성 패널티 |
| 초기 | `todayNutritionProvider` — 오늘 식사 항목 영양소 합산 |
| 2026-02-17 | `WeeklyMealSummary` + `weeklyMealSummaryProvider` 추가 — 대시보드 주간 요약 카드 연동 |
| 2026-02-17 | Repository 전 쓰기 작업에 `[ReFeco][MealPlan]` 태그 debugPrint 로깅 추가 |
| 2026-02-17 | 단위 테스트 작성: `GenerateMealPlan` usecase (기간·끼니·다양성 패널티), `WeeklyMealSummary` 데이터 클래스 — 총 14개 테스트 전체 통과 |
| 2026-02-17 | DAO/Repository/Notifier에 `updateEntryServings` 추가 — 상세 화면 팝업 메뉴·롱프레스로 인분 수정 |
| 2026-02-17 | 상세 화면 AppBar에 클립보드 복사 버튼 추가 — 텍스트 형식으로 식단 내보내기 (Clipboard.setData) |
| 2026-02-18 | `meal_plan_dao.dart` — `updateEntryRecipe(entryId, recipeId)` 추가 (Drift 컴패니언 패턴) |
| 2026-02-18 | `meal_plan_repository_impl.dart` — `updateEntryRecipe` 구현 + `[ReFeco][MealPlan]` 로깅 |
| 2026-02-18 | `MealPlanNotifier.updateEntryRecipe(planId, entryId, recipeId)` 추가 — `recipesProvider.future`로 레시피 정보 조회 후 DAO 호출 + 양쪽 provider invalidate |
| 2026-02-18 | `_MealEntryTile` 팝업 메뉴에 "레시피 교체" 항목 추가 — `_RecipeSearchSheet` BottomSheet 표시 |
| 2026-02-18 | `_RecipeSearchSheet` ConsumerStatefulWidget 신규 — 검색바 + 카테고리 칩(전체/한식/양식/중식/일식/기타) + 클라이언트 사이드 필터 + `DraggableScrollableSheet` ListView |
| 2026-02-18 | `meal_plan_dao.dart` — `deleteEntry(String entryId)` 추가 |
| 2026-02-18 | `meal_plan_repository_impl.dart` — `addEntry`, `deleteEntry` 구현 + `[ReFeco][MealPlan]` 로깅 (uuid 패키지 import 추가) |
| 2026-02-18 | `MealPlanNotifier` — `addEntry`, `deleteEntry` 추가 — `recipesProvider.future`로 레시피 정보 조회 후 DAO 호출 + provider invalidate |
| 2026-02-18 | `MealPlanDetailScreen` 날짜 카드를 `InkWell`로 감싸 탭 시 `_DayNutritionSheet` 오픈, trailing 화살표 아이콘 추가 |
| 2026-02-18 | `_DayNutritionSheet` 신규 — `DraggableScrollableSheet` 기반, 헤더 + 영양 섹션 + 식사 목록 + 식사 추가 버튼, `mealPlanByIdProvider(planId)` watch로 실시간 갱신 |
| 2026-02-18 | `_NutritionSummarySection` / `_NutrientRow` 신규 — `nutritionByDateProvider(date)` + `effectiveGoalsProvider` watch, 4대 영양소 Progress bar + 목표 없음 안내 |
| 2026-02-18 | `_SheetMealEntryTile` 신규 — 바텀시트 전용 타일, 팝업 메뉴에 삭제 옵션(확인 다이얼로그 → `deleteEntry`) 추가 |
| 2026-02-18 | `_RecipeSearchSheet` 확장 — `entryId?`/`date?`/`mealType?` 파라미터 추가, 교체 모드(entryId non-null) / 추가 모드(entryId null) 분기 처리 |
| 2026-02-18 | `meal_plan_evaluation_providers.dart` 신규 — `NutrientLimitResult`, `DayNutritionEvaluation` 모델 + `mealPlanDayEvaluationProvider(date)`: 날짜별 건강 제한 기준 준수 여부 평가 (allRestrictions × nutritionByDate 교차 분석) |
| 2026-02-18 | `MealPlanDetailScreen` 날짜 카드 헤더에 평가 배지 추가 — 초과 시 🟡 warning, 충족 시 🟢 check 아이콘 (Tooltip 포함) |
| 2026-02-18 | `_NutritionSummarySection` 개선 — 표시 영양소 4개(칼로리·탄수화물·단백질·지방) → 6개(+식이섬유·나트륨), 내부 Column 구조로 변경 |
| 2026-02-18 | `_RestrictionEvaluationCard` + `_RestrictionRow` 신규 — 활성 건강 제한 기준 평가 결과를 진행 바와 함께 표시, 초과 항목 상위 정렬 |
| 2026-02-18 | **[식단 생성 고급 옵션]** `PlanGenerationMode` enum 추가(balanced/fridgeMaximize/expiringFirst/budgetFirst/nutritionGreen). `GenerateMealPlanParams`에 mode/expiringIngredientIds/recipeCostsMap/requiredTags 추가. 당일 메인 중복 hard exclude 강화. `MealPlanNotifier.generateAndSavePlan`에 mode·dietaryTags 파라미터 추가 + 모드별 전처리. `GeneratePlanScreen`에 고급 설정 패널(생성 우선순위 RadioListTile + 식이 필터 FilterChip) 추가. `allRecipesCostMapProvider` budget_providers.dart에 추가. 단위 테스트 `generate_meal_plan_test.dart` 17개 통과 |
| 2026-02-21 | **[dishRole 추가]** `MealPlanEntry`에 `dishRole: String?` 컬럼 추가 ('main'/'side'/'dessert', null=주요리). `dishRoleLabel` getter 추가. `schemaVersion v10→v11` 마이그레이션: `meal_plan_entries`에 `dish_role` 컬럼 추가. |
| 2026-02-21 | **[FridgeLeftover 연동]** `MealPlanEntry`에 `leftoverItemId: String?` 추가 — 레시피가 아닌 냉장고 남은음식(`FridgeLeftover`) 기반 entry 지원. `isLeftover` getter 추가. `schemaVersion v11→v12` 마이그레이션: `meal_plan_entries`에 `leftover_item_id` 컬럼 추가. |
| 2026-03-10 | **[gram 기반 양 조절]** `MealPlanEntriesTable`에 `gramQuantity`, `gramsPerServing` RealColumn 추가. `schemaVersion v13→v14` 마이그레이션 적용. `MealPlanEntry`에 `gramQuantity`, `gramsPerServing` 필드 추가, `isGramMode` getter, `effectiveCalories` getter(gram/인분 모드 분기 칼로리 계산) 추가. `MealPlanDao.updateEntryGrams()` 추가. `MealPlanRepositoryImpl.updateEntryGrams()` 추가 + `addEntry()`에 gramsPerServing 저장. `MealPlanNotifier.updateEntryGrams()` 추가, `addEntry()` 시 `_computeGramsPerServing()` 호출해 gramsPerServing 자동 계산·저장. `todayNutritionProvider`에서 gram 모드 비율(calRatio) 적용해 전 영양소 합산. `MealPlanDetailScreen`: `_showGramDialog()` 추가, 팝업 메뉴를 "양 수정 (인분)" / "양 수정 (gram)"으로 분리, subtitle에 gram/인분 모드 표시, 칼로리 합계에 `effectiveCalories` 사용, 클립보드 공유 텍스트에 gram 모드 반영. |

---

## 미구현 / 개선 필요 사항

- [x] 플랜 내 개별 식사 항목 수정 — 인분(servings) 수정 지원
- [x] 플랜 삭제 전 확인 다이얼로그
- [x] 플랜 이름 수정 기능
- [x] 플랜 비활성화(isActive) 토글 기능
- [x] 날짜별 칼로리 합계 표시 (상세 화면)
- [x] 플랜 공유/내보내기 — 클립보드 텍스트 복사 (외부 공유 미지원)
- [x] 식사 항목 레시피 교체 기능 — `_RecipeSearchSheet` BottomSheet로 검색 후 교체
- [x] **날짜 헤더 탭 → `_DayNutritionSheet` 바텀시트** — 날짜별 영양 상세 + 목표 대비 달성률
- [x] **식사 항목 추가** — 바텀시트 내 [+ 식사 추가] → 식사유형 선택 → 레시피 검색 → `addEntry`
- [x] **식사 항목 삭제** — 바텀시트 팝업 메뉴 → 확인 다이얼로그 → `deleteEntry`
- [x] **일별 영양 평가** — `mealPlanDayEvaluationProvider`로 건강 제한 기준 대비 실제 섭취량 평가, 날짜 카드 배지 + `_RestrictionEvaluationCard` 표시
- [x] **영양 현황 확장** — 바텀시트 DRI 섹션에 식이섬유·나트륨 추가 (6개 영양소)
- [x] **식단 생성 고급 옵션** — `PlanGenerationMode` enum (5가지 모드), 식이 태그 필터, 당일 중복 방지 강화
- [x] **GeneratePlanScreen 고급 설정 패널** — 생성 우선순위 RadioListTile + 식이 필터 FilterChip 8개
- [x] **MealPlanEntry dishRole** — 끼니 내 역할(주요리/반찬/간식) 구분 필드 추가
- [x] **FridgeLeftover 연동** — `leftoverItemId`로 남은음식 항목을 식단 entry로 등록 가능
- [x] **gram 기반 양 조절** — `gramQuantity`/`gramsPerServing` 필드 추가, gram 모드/인분 모드 분기 칼로리 계산(`effectiveCalories`), 팝업 메뉴 분리, gram 다이얼로그 (`_showGramDialog`) 추가
- [ ] **dishRole 기반 UI** — GeneratePlanScreen에서 주요리/반찬 수 설정 UI
- [ ] **FridgeLeftover 기반 식단 생성** — 남은음식을 자동 식단 entry로 배정하는 알고리즘
- [ ] **gram 모드 전체 영양소 비율 적용** — `nutritionByDateProvider` 및 `_DayNutritionSheet` 영양 섹션에서도 gram 비율을 적용한 정확한 영양소 합산 (현재 `todayNutritionProvider`만 적용됨, 확인 필요)
