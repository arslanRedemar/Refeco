# 기능 요구사항 폼 — 레시피 관리

---

## 기능명
레시피 관리 (Recipe)

## 기능 설명
요리 레시피를 등록·조회·수정·삭제하는 기능.
카테고리·식사 유형별 분류, 영양 정보 포함, 사용자 직접 생성 여부 구분.
냉장고 재료 기반 레시피 추천 기능 포함.

---

## 데이터 모델

### Recipe
| 필드 | 타입 | 기본값 | 설명 |
|------|------|--------|------|
| id | String (UUID) | - | 고유 식별자 |
| name | String | - | 레시피 이름 |
| description | String | `''` | 설명 |
| category | String | - | 카테고리 (한식/양식/중식 등) |
| mealTypes | List\<String\> | `['breakfast','lunch','dinner']` | 식사 유형 (복수 선택 가능 — schemaVersion v5→v6에서 단일 String→JSON array로 마이그레이션) |
| servings | int | `2` | 인분 수 |
| cookingTimeMinutes | int | `30` | 조리 시간 (분) |
| instructions | String | `''` | 조리 방법 |
| tags | List\<String\> | `[]` | 태그 목록 |
| imageUrl | String? | null | 이미지 URL |
| isUserCreated | bool | `false` | 사용자 직접 생성 여부 |
| createdAt | DateTime | - | 생성일 |
| ingredients | List\<RecipeIngredient\> | `[]` | 재료 목록 |
| nutritionInfo | NutritionInfo? | null | 영양 정보 |

### RecipeIngredient
| 필드 | 타입 | 설명 |
|------|------|------|
| ingredientId | String | 연결 재료 ID |
| name | String | 재료명 |
| quantity | double | 수량 |
| unit | String | 단위 |

### NutritionInfo (한국인 영양소 섭취기준 KDRI 2025 — 20개)
| 필드 | 타입 | 단위 | 설명 |
|------|------|------|------|
| calories | double | kcal | 에너지 |
| carbohydrates | double | g | 탄수화물 |
| sugar | double | g | 당류 |
| fiber | double | g | 식이섬유 |
| protein | double | g | 단백질 |
| fat | double | g | 지방 |
| saturatedFat | double | g | 포화지방 |
| transFat | double | g | 트랜스지방 |
| cholesterol | double | mg | 콜레스테롤 |
| sodium | double | mg | 나트륨 |
| calcium | double | mg | 칼슘 |
| iron | double | mg | 철분 |
| potassium | double | mg | 칼륨 |
| zinc | double | mg | 아연 |
| phosphorus | double | mg | 인 |
| vitaminC | double | mg | 비타민C |
| vitaminA | double | μg RAE | 비타민A |
| vitaminD | double | μg | 비타민D |
| folate | double | μg | 엽산 |
| vitaminB12 | double | μg | 비타민B12 |

---

## CRUD 정의

| 구분 | 화면/액션 | 설명 |
|------|-----------|------|
| CREATE | 레시피 추가 화면 (`/recipes/add`) | 이름·카테고리·재료 선택·태그·영양정보 등 입력 후 저장. **유저 레시피는 저장 시점에 영양소 계산 → DB 영구 저장** |
| READ | 레시피 목록 화면 (`/recipes`) | **페이지 단위 로드** (`getPage`, pageSize=20). 무한 스크롤. 필터·정렬은 `RecipePageNotifier` 상태로 관리 |
| READ | 레시피 상세 화면 (`/recipes/:recipeId`) | 재료·조리법·영양정보 상세 조회 |
| READ | 식사 유형별 조회 | breakfast/lunch/dinner/snack 필터링 |
| READ | 레시피 추천 화면 (`/recipes/recommend`) | 냉장고 재료 기반 매칭 점수 산출 후 추천 (`watchAll` 전체 로드) |
| UPDATE | 레시피 수정 화면 (`/recipes/:recipeId/edit`) | **모든 레시피** 수정 가능 (isUserCreated 제한 제거). `AddRecipeScreen(editRecipeId: id)` 재사용. **유저 레시피는 재료 변경 시 영양소 재계산 → DB upsert** |
| DELETE | 레시피 상세 화면 | 레시피 삭제 (isUserCreated 제한 제거 예정 — 현재 상세 화면에 수정 버튼만 추가됨) |

---

## 인터페이스 문구

| 위치 | 문구 | 수정 가능 여부 |
|------|------|---------------|
| 목록 빈 상태 | `레시피가 없습니다.` | ✅ 수정 가능 |
| 로딩 오류 | `오류: {error}` | ✅ 수정 가능 |
| 추천 화면 재료 매칭 라벨 | `재료 매칭` | ✅ 수정 가능 |
| 추천 화면 영양 균형 라벨 | `영양 균형` | ✅ 수정 가능 |
| AppBar 추천 버튼 툴팁 | `추천` | ✅ 수정 가능 |
| 레시피 추가 완료 | `레시피가 추가되었습니다.` | ✅ 수정 가능 |
| 레시피 삭제 확인 | `레시피를 삭제하시겠습니까?` | ✅ 수정 가능 |
| 이미지 URL 힌트 | `https://example.com/image.jpg — URL만 지원됩니다` | ✅ 수정 가능 |
| 이미지 URL 유효성 오류 | `올바른 URL을 입력하세요 (http:// 또는 https://)` | ✅ 수정 가능 |
| 읽기 전용 Chip | `읽기 전용` | ✅ 수정 가능 |
| 읽기 전용 툴팁 | `기본 제공 레시피는 수정 및 삭제가 불가합니다.` | ✅ 수정 가능 |
| 레시피 수정 완료 | `레시피가 수정되었습니다.` | ✅ 수정 가능 |
| 재료 선택 바텀시트 제목 | `재료 선택` | ✅ 수정 가능 |
| 재료 검색 힌트 | `재료 검색...` | ✅ 수정 가능 |
| 수량 입력 다이얼로그 제목 | `{재료명} 추가` | ✅ 수정 가능 |
| 재료 없음 안내 | `재료가 없습니다` | ✅ 수정 가능 |

---

## 화면 목록

| 화면명 | 경로 | 설명 |
|--------|------|------|
| RecipeListScreen | `/recipes` | 전체 레시피 목록 |
| AddRecipeScreen | `/recipes/add` | 레시피 추가 폼 (`editRecipeId: null`) |
| AddRecipeScreen (수정) | `/recipes/:recipeId/edit` | 레시피 수정 폼 (`editRecipeId: recipeId`). 기존 데이터 `initState`에서 로드 |
| RecipeDetailScreen | `/recipes/:recipeId` | 레시피 상세·수정 버튼·삭제 |
| RecipeRecommendationScreen | `/recipes/recommend` | 냉장고 기반 레시피 추천 |

---

## 식사 유형 옵션

> `mealTypes`는 복수 선택 가능한 `List<String>`. `mealTypeLabel` getter: `mealTypes.map(mealTypeToLabel).join('·')`.

| 값 | 표시 라벨 |
|----|----------|
| `breakfast` | 아침 |
| `lunch` | 점심 |
| `dinner` | 저녁 |
| `snack` | 간식 |

---

## 상태 관리 (Riverpod)

| Provider | 타입 | 설명 |
|----------|------|------|
| `recipesProvider` | `Stream<List<Recipe>>` | 전체 레시피 스트림 — 추천/식단 기능용 |
| `recipeByIdProvider(id)` | `Future<Recipe?>` | ID로 단일 레시피 조회 |
| `recommendedRecipesProvider` | `Future<List<RecipeScore>>` | 냉장고 재료 기반 추천 결과 |
| `recipePageNotifierProvider` | `RecipePageNotifier` | **레시피 목록 페이지네이션** — 필터·정렬 상태 포함 |
| `recipeNotifierProvider` | `RecipeNotifier` | 추가·수정·삭제 CRUD |

### RecipePageState 필드

| 필드 | 타입 | 기본값 | 설명 |
|------|------|--------|------|
| `recipes` | `List<Recipe>` | `[]` | 지금까지 로드된 레시피 (DB 필터 적용) |
| `isLoadingMore` | bool | `false` | 페이지 로드 중 여부 |
| `hasMore` | bool | `true` | 다음 페이지 존재 가능 여부 |
| `nextOffset` | int | `0` | 다음 쿼리에 쓸 DB offset |
| `searchQuery` | String | `''` | 이름 검색 (DB LIKE, 400ms 디바운스) |
| `category` | String | `'all'` | 카테고리 필터 (DB WHERE) |
| `mealType` | String | `'all'` | 식사 유형 필터 (DB LIKE) |
| `tags` | `List<String>` | `[]` | 태그 필터 (메모리 AND) |
| `sortBy` | String | `'default'` | 정렬 기준: `default` / `time` / `calories` (메모리) |
| `displayRecipes` | `List<Recipe>` (getter) | — | tags 필터 + sortBy 적용한 최종 목록 |

### RecipePageNotifier 메서드

| 메서드 | DB 재쿼리 | 설명 |
|--------|-----------|------|
| `loadMore()` | ✅ | 다음 페이지 로드 (이미 로딩 중이거나 hasMore=false면 무시) |
| `updateSearchFilter(String)` | ✅ | 검색어 변경 → offset 리셋 후 page 1부터 재로드 |
| `updateCategoryFilter(String)` | ✅ | 카테고리 변경 → 재로드 |
| `updateMealTypeFilter(String)` | ✅ | 식사 유형 변경 → 재로드 |
| `updateTagsFilter(List<String>)` | ❌ | 태그 변경 → 메모리 필터만 적용 |
| `updateSortBy(String)` | ❌ | 정렬 변경 → 메모리 정렬만 적용 |
| `refresh()` | ✅ | 현재 필터 유지, page 1부터 재로드 |

> 버전 카운터(`_loadVersion`)로 경쟁 조건 방지 — 필터 변경 중 이전 응답 자동 폐기.

### RecipeNotifier 메서드

| 메서드 | 설명 |
|--------|------|
| `addRecipe(Recipe)` | 신규 레시피 추가 → `recipesProvider` invalidate + `recipePageNotifierProvider.refresh()` |
| `updateRecipe(Recipe)` | 레시피 수정 → `recipesProvider` / `recipeByIdProvider(id)` invalidate + `refresh()` |
| `deleteRecipe(String id)` | 레시피 삭제 → invalidate + `refresh()` |

### RecipeListScreen 로컬 상태

| 상태 | 설명 |
|------|------|
| `_scrollController` | 스크롤 끝 감지 → `loadMore()` 호출 (하단 300px 진입 시) |
| `_searchController` | 검색 TextField 컨트롤러 |
| `_searchDebounce` | 400ms 디바운스 Timer |

> 필터·정렬 상태는 `RecipePageState`에서 관리. 화면 로컬 상태에서 제거됨.

---

## 추천 알고리즘 (우선순위 기반)

### 핵심 원칙

퍼센트 가중 합산 방식을 폐기하고 **우선순위 Tier 기반 정렬**로 교체.

> "영양소 기준을 충족하는 레시피가 항상 먼저. 충족하지 못하면 그 다음 기준으로 결정."

---

### 1단계: 필터링 (해당 레시피 자체를 목록에서 제외)

순서대로 적용. 통과한 레시피만 순위 산정 대상.

1. **식사 유형 필터** — `mealType` 파라미터 (기존)
2. **알레르기 필터** — `HealthProfile.allergies` 키워드가 재료명에 포함된 레시피 제외
   - 매핑: `dairy`→유제품, `gluten`→밀가루류, `nuts`→견과류, `eggs`→달걀, `shellfish`→갑각류, `fish`→생선류, `soy`→콩류, `wheat`→밀류
3. **식이 선호 필터** — `HealthProfile.dietaryPreferences` 기반
   - `vegetarian`: 육류 재료 포함 시 제외
   - `vegan`: 육류 + 유제품·달걀 포함 시 제외
   - `low_carb`: 탄수화물 > 50g 제외
   - `low_sodium`: 나트륨 > 600mg 제외
4. **건강 제한(HealthRestriction) 필터** — 영양소 제한 초과 레시피 제외 (기존)

---

### 2단계: 영양 티어 산정 (Nutrition Tier)

**우선순위 1번** — 모든 핵심 영양소가 1끼 적정 범위 안에 드는지 판별.

1끼 목표값 산출:
- 건강 프로필(체중·키 있음): Mifflin-St Jeor TDEE / 3
- 건강 프로필 없음: `NutritionConstants` 고정값 / 3

적정 범위: **목표값의 60% ~ 140%**

| Tier | 조건 | 의미 |
|------|------|------|
| 0 | 칼로리·탄수화물·단백질·지방·식이섬유 **5가지 모두** 범위 내 | 완벽한 영양 균형 |
| 1 | 5가지 중 **3~4가지** 범위 내 | 양호 |
| 2 | 5가지 중 **1~2가지** 범위 내 | 미흡 |
| 3 | 5가지 모두 범위 밖 (영양 정보 없음 포함) | 부적합 |

---

### 3단계: 같은 Tier 내 보조 정렬 기준 (우선순위 순)

Tier가 같을 때만 아래 기준을 순서대로 적용.

**우선순위 2번 — 건강 조건 점수** (질환이 있을 때만 유효):

| 질환 | 패널티 조건 (-0.3) | 보너스 조건 (+0.2) |
|------|-------------------|-------------------|
| 고혈압 | 나트륨 > 700mg | 나트륨 < 400mg |
| 당뇨 | 당류 > 20g | 당류 < 10g |
| 고지혈증 | 포화지방 > 8g | 포화지방 < 4g |
| 신장질환 | 단백질 > 20g 또는 칼륨 > 700mg | 단백질 < 12g |
| 빈혈 | 철분 < 2mg | 철분 > 4mg |

healthScore = 1.0 + 보너스합 + 패널티합, clamp(0, 1).
질환 없음: healthScore = 1.0 (항상 동률).

**우선순위 3번 — 재료 매칭 점수**:
- 필수 재료 60% + 선택 재료 40% 가중치 (기존 유지)

---

### 4단계: 최종 정렬 공식

```
sort 기준: (nutritionTier ASC, healthScore DESC, matchingScore DESC)
```

Tier가 낮을수록(= 영양 균형이 좋을수록) 앞에 온다.
같은 Tier 내에서는 건강 점수가 높은 것 → 재료 매칭이 높은 것 순.

---

### RecipeScore 구조

```dart
class RecipeScore {
  final Recipe recipe;
  final int nutritionTier;     // 0~3 (낮을수록 영양 균형 우수)
  final double healthScore;    // 0.0~1.0 (질환 없거나 프로필 없으면 1.0)
  final double matchingScore;  // 0.0~1.0 (재료 매칭률)
}
```

> `totalScore` 필드 제거. 정렬은 3-key lexicographic 방식으로 처리.

---

### UI 색상 기준 (nutritionTier 기반으로 변경)

| Tier | 색상 | 설명 |
|------|------|------|
| 0 | primary | 영양 균형 완벽 |
| 1 | accent | 양호 |
| 2 | secondary | 미흡 |
| 3 | muted | 부적합 |

## 화면 구성

### RecipeListScreen
- 상단 검색바 (`TextField`) — 400ms 디바운스 → `updateSearchFilter()` (DB LIKE)
- 카테고리 ChipGroup — 전체/한식/양식 등 → `updateCategoryFilter()` (DB WHERE)
- 식사 유형 ChipGroup — 전체/아침/점심/저녁/간식 → `updateMealTypeFilter()` (DB LIKE)
- 태그 필터 행 — 저염식·채식·비건·할랄·고단백·저칼로리·저지방·글루텐프리 FilterChip → `updateTagsFilter()` (메모리 AND)
- 정렬 버튼 — AppBar PopupMenuButton: 기본순 / 조리시간 짧은 순 / 칼로리 낮은 순 → `updateSortBy()` (메모리)
- 추천 아이콘 버튼 (AppBar) — `/recipes/recommend`로 이동
- **무한 스크롤 ListView** — `ScrollController` 하단 300px 진입 시 `loadMore()` 호출
- 하단 로딩 인디케이터 — `isLoadingMore=true`이고 아이템이 있을 때 목록 끝에 표시
- 첫 로드 중 전체 `CircularProgressIndicator`, 완료 후 빈 상태 안내

### AddRecipeScreen
- `editRecipeId` optional 파라미터로 추가/수정 모드 분기
  - 수정 모드 (`editRecipeId != null`): `initState`에서 `recipeByIdProvider`로 기존 데이터 로드
  - 저장 시 수정 모드: `updateRecipe()` 호출 / 추가 모드: `addRecipe()` 호출
- 기본 정보: 이름, 카테고리, 식사 유형, 인분, 조리 시간
- 이미지 URL 필드 (`이미지 URL (선택)`) — `http(s)://` 유효성 검사
- **재료 선택 섹션 (신규)** — `_IngredientEntry` 리스트 표시 + `재료 추가` 버튼
  - 재료 추가 버튼 탭 → `_showIngredientPicker()` 바텀시트
  - 바텀시트: 검색 TextField + `allIngredientsProvider` 재료 목록 → 선택 후 수량/단위 입력 다이얼로그
  - 재료별 수량·단위·선택 여부(`isOptional`) 표시, 삭제 아이콘
- **태그 선택 섹션 (신규)** — FilterChip 8개 (저염식·채식·비건·할랄·고단백·저칼로리·저지방·글루텐프리)
- 영양 정보 입력 섹션 (20개 영양소)
- 저장 시 `showSuccessSnackBar` 표시

### RecipeDetailScreen
- AppBar에 **수정 버튼(신규)** 추가 — 모든 레시피 (`context.push('/recipes/$id/edit')`)
- 삭제 버튼: isUserCreated=true인 레시피에서만 노출, 삭제 전 `showDeleteConfirmDialog`
- 영양 정보 카드 (`_NutritionInfoCard`): 20개 영양소 3섹션 표시
  - 다량 영양소: 에너지/탄수화물/당류/식이섬유/단백질/지방/포화지방/트랜스지방/콜레스테롤
  - 무기질: 나트륨/칼슘/철/칼륨/아연/인
  - 비타민: 비타민C/A/D/엽산/B12
  - 값이 0 이하이면 `-` 표시 (정보 미수록 구분)
  - 들여쓰기(`  `) 시작 항목은 12px 서브텍스트로 회색 표시

---

## 구현 이력

| 날짜 | 내용 |
|------|------|
| 초기 | RecipeListScreen, AddRecipeScreen, RecipeDetailScreen, RecipeRecommendationScreen 기본 CRUD |
| 초기 | 냉장고 재료 기반 추천 알고리즘 (RecommendRecipes UseCase) — 재료 매칭 60% + 영양 균형 40% |
| 초기 | 식사 유형(breakfast/lunch/dinner/snack) 필터링, NutritionInfo 표시 |
| 2026-02-17 | Repository 전 쓰기 작업에 `[ReFeco][Recipe]` 태그 debugPrint 로깅 추가 |
| 2026-02-17 | 단위 테스트 작성: `Recipe` entity (mealTypeLabel), `RecommendRecipes` usecase (필터·매칭·limit) — 총 12개 테스트 전체 통과 |
| 2026-02-17 | 레시피 삭제 전 확인 다이얼로그 (`showDeleteConfirmDialog` 재사용) — RecipeDetailScreen |
| 2026-02-17 | 레시피 추가 완료 스낵바 (`showSuccessSnackBar` 재사용) — AddRecipeScreen, RecipeDetailScreen |
| 2026-02-17 | 레시피 카테고리 필터 (ChipGroup) + 검색바 — RecipeListScreen 클라이언트 사이드 |
| 2026-02-17 | 이미지 URL 필드 추가 — AddRecipeScreen에 `이미지 URL (선택)` TextFormField + URL 유효성 검사 |
| 2026-02-17 | 씨앗 데이터 읽기 전용 명확화 — RecipeDetailScreen에 `읽기 전용` Chip 표시 (isUserCreated=false 시), 삭제 버튼 조건부 숨김 유지 |
| 2026-02-18 | 추천 알고리즘 건강 프로필 개인화 — 알레르기 필터(`_allergyKeywords`), 식이 선호 필터(`_dietKeywords`, low_carb, low_sodium), 건강 조건 점수(`_calculateHealthScore`), TDEE 기반 개인화 영양 점수(`_computeTdee`) 구현 |
| 2026-02-18 | RecipeScore에 `healthScore` 필드 추가 (프로필 없으면 -1.0), 종합 점수 공식 변경 (프로필 있을 때: 매칭 50% + 영양 30% + 건강 20%) |
| 2026-02-18 | RecipeRecommendationScreen UI 업데이트 — 건강 적합도 점수 바 표시, 점수 색상 기준 변경(0.75+/0.55+/미만), 건강 프로필 필터 적용 배너(`_HealthProfileBanner`) 추가 |
| 2026-02-18 | 추천 알고리즘 우선순위 Tier 기반으로 전면 교체 — `RecipeScore`에서 `totalScore`·`nutritionScore` 제거, `nutritionTier(0~3)` 추가; 정렬 공식을 가중 합산에서 3-key 사전식(tier ASC, healthScore DESC, matchingScore DESC)으로 변경; `_calcNutritionTier` (60%~140% 범위 5개 영양소 판별), `_calcHealthScore`, `_calcMatchingScore` 메서드로 재구성; 상수를 top-level에서 `static const` 클래스 멤버로 이동 |
| 2026-02-18 | RecipeRecommendationScreen UI 업데이트 — `totalScore`·`nutritionScore` 바 제거, 카드 상단 영양 티어 뱃지(`_tierLabel`/`_tierColor`) 추가, 건강 적합도 바는 `healthScore < 1.0` 일 때만 표시 |
| 2026-02-18 | **[버그 수정]** `RecipeRepositoryImpl._mapWithDetails()`에 `_computeNutritionFromIngredients()` 추가 — `nutrition_info_table`에 데이터가 없는 시드 레시피(170개)에 대해 재료의 100g당 영양소에서 1인분 영양소를 자동 계산 (단위 변환: g/kg/ml/L/큰술/작은술/컵/약간 지원, 변환 불가 단위는 제외) |
| 2026-02-18 | **[영양소 20개 확장]** `NutritionInfo` 도메인 엔티티에 `transFat`, `cholesterol`, `vitaminA`, `vitaminD`, `zinc`, `phosphorus`, `folate`, `vitaminB12` 8개 필드 추가 (KDRI 2025 기준). `ingredients_table`에 `gramsPerUnit` nullable real 컬럼 추가 (schemaVersion 9→10 마이그레이션). `_seedIngredients()` upsert 전환 (`insertOrReplace` 배치). `ingredients.json` 40개 재료에 신규 영양소 데이터 추가 |
| 2026-02-18 | **[영양 계산 정확도 개선]** `_unitToGrams()` 전면 확장 — qualifier 제거, `(NNN그램)` 힌트, `gramsPerUnit` 폴백, 25+ 신규 단위(팩/봉지/캔/알/조각/포기/단/통/송이/줄기/바퀴/번/잔 등) 추가. `_parseAmount()` 재작성 — 내장 그램 추출, 혼합 분수(`1+1/2`), 하이픈 범위, 텍스트 접두사 제거, defaultUnit 폴백. `ingredients.json` 70개 재료에 `gramsPerUnit` + 17개 영양 0 재료 수정. 단위 변환 성공률: ~40% → **94.1%** (48개→0개 실패) |
| 2026-02-18 | **[RecipeDetailScreen UI]** 영양 정보 표시를 기존 7개 인라인 → `_NutritionInfoCard` 위젯으로 교체. 한국인 영양소 섭취기준(KDRI 2025) 20개 영양소를 3섹션(다량/무기질/비타민)으로 구조화. 값 ≤0은 `-` 표시. 들여쓰기 서브 항목(당류/식이섬유/포화지방/트랜스지방) 별도 스타일 |
| 2026-02-18 | **[레시피 등록·수정 개선]** `recipe_dao.dart`에 `deleteIngredientsByRecipeId`·`upsertNutritionInfo` 추가. `RecipeRepositoryImpl.updateRecipe()` 구현(메타데이터+재료+영양 atomic 업데이트). `RecipeNotifier.updateRecipe()` 추가 + `recipesProvider`/`recipeByIdProvider` invalidate. `/recipes/:recipeId/edit` 서브라우트 추가. `RecipeDetailScreen` AppBar 수정 버튼 추가(모든 레시피). `AddRecipeScreen` 수정 모드 지원(`editRecipeId`), 재료 선택 바텀시트 UI, 태그 FilterChip 8개 추가 |
| 2026-02-18 | **[레시피 목록 필터 강화]** RecipeListScreen에 태그 필터 행(다중선택 AND) + 정렬 PopupMenuButton(기본순/조리시간/칼로리) 추가. 단위 테스트 `recipe_tag_filter_test.dart` 8개 통과 |
| 2026-02-21 | **[mealType → mealTypes]** `Recipe.mealType: String` 필드를 `mealTypes: List<String>`으로 변경. 기본값 `['breakfast','lunch','dinner']`. `mealTypeLabel` getter를 `mealTypes.map(mealTypeToLabel).join('·')`으로 교체. DB `schemaVersion v5→v6` 마이그레이션: 기존 단일 값을 JSON array로 변환. `RecipesTable`의 컬럼 타입/직렬화 변경, `RecipeDao`·`RecipeRepositoryImpl` 매핑 업데이트. |
| 2026-03-09 | **[레시피 목록 페이지네이션]** `RecipeDao.getPageFiltered(limit, offset, searchQuery, category, mealType)` 추가. `RecipeRepository.getPage()` 인터페이스 + `RecipeRepositoryImpl.getPage()` 구현 — `Future.wait`으로 페이지 내 레시피 상세(재료+영양) 병렬 로드. `RecipePageState` 클래스 신설(recipes, isLoadingMore, hasMore, nextOffset, 필터 5종, sortBy, displayRecipes getter). `RecipePageNotifier` 신설 — loadMore/updateSearchFilter/updateCategoryFilter/updateMealTypeFilter/updateTagsFilter/updateSortBy/refresh 메서드, 버전 카운터 경쟁 조건 방지. `RecipeListScreen` 전면 리팩터링 — `recipesProvider` → `recipePageNotifierProvider`, `ScrollController` 무한 스크롤, 검색 400ms 디바운스, 하단 로딩 인디케이터. `RecipeNotifier`(CRUD) add/update/delete에 `recipePageNotifierProvider.refresh()` 연동 추가. |
| 2026-03-09 | **[유저 레시피 영양소 DB 영구 저장]** `RecipeDao.deleteNutritionByRecipeId()` 추가. `RecipeRepositoryImpl`에 `_nutritionToCompanion()` 헬퍼(중복 Companion 빌드 제거) + `_computeAndSaveNutrition(recipeId, servings, {insert})` 추가. `addRecipe()` / `updateRecipe()` 영양 저장 전략 변경: ① 수동 입력 nutritionInfo 있으면 그대로 저장, ② `isUserCreated=true`이면 등록/수정 시점에 재료 기반 계산 후 DB 영구 저장(insert/upsert), ③ 비유저(시드) 레시피는 저장하지 않고 브라우징 시 런타임 계산 유지(향후 서버 자원 절약 목적). |

---

## 미구현 / 개선 필요 사항

- [x] 레시피 삭제 전 확인 다이얼로그
- [x] 레시피 추가/수정 완료 스낵바
- [x] 레시피 카테고리 필터 (목록 화면)
- [x] 레시피 검색 기능
- [x] 이미지 업로드 지원 제외 — URL 전용 필드 및 힌트 텍스트로 UX 명확화
- [x] 씨앗 데이터(seed) 이외 레시피 수정 가능 여부 구분 명확화
- [x] **추천 알고리즘 건강 프로필 개인화** — 알레르기·식이 선호 필터 + 건강 조건 점수 + 프로필 기반 영양 점수
- [x] **RecipeRecommendationScreen UI 업데이트** — `healthScore` 표시, 알레르기/식이 필터 적용 여부 표시
- [x] **추천 알고리즘 우선순위 Tier 기반으로 전면 교체** — `nutritionTier` 도입, 3-key 사전식 정렬, UI 영양 티어 뱃지
- [x] **NutritionInfo 20개 영양소 확장** (KDRI 2025) — DB 스키마, 시드 데이터, UI 모두 반영
- [x] **재료 영양 계산 정확도 개선** — 단위 변환 0실패 달성 (94.1% 재료 계산 성공)
- [x] **RecipeDetailScreen 영양 정보 카드** — 20개 영양소 3섹션 표시, 0값 `-` 처리
- [x] **레시피 수정 모드** — `AddRecipeScreen(editRecipeId)` 수정 모드, `/recipes/:recipeId/edit` 라우트, 모든 레시피 수정 가능
- [x] **재료 선택 UI** — `allIngredientsProvider` 기반 바텀시트 재료 선택, 수량/단위 입력
- [x] **태그 선택** — 저염식·채식 등 8개 미리 정의된 태그 FilterChip
- [x] **RecipeListScreen 태그 필터** — 다중선택 AND 방식 FilterChip 행
- [x] **RecipeListScreen 정렬** — 조리시간·칼로리 기준 정렬 PopupMenuButton
- [x] **레시피 목록 페이지네이션** — `RecipePageNotifier` + `getPageFiltered` (pageSize=20, 무한 스크롤, DB 레벨 검색/카테고리/식사유형 필터, 메모리 레벨 태그/정렬)
- [x] **유저 레시피 영양소 DB 영구 저장** — 등록/수정 시 재료 기반 자동 계산 → `nutrition_info_table` 저장. 시드 레시피는 런타임 계산 유지
- [ ] 레시피 추천 알고리즘 개선 — 조합 기반 일일 영양 목표 달성, ConsumptionLog 잔여 영양 반영, 재료 연속성 점수, 실구매 비용 기반 예산 필터, 다양성 강제(7일 이력)
